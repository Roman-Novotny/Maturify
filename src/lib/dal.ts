import "server-only";
import { cache } from "react";
import { redirect } from "next/navigation";
import { getProvider, isAiConfigured } from "@/lib/ai/client";
import { getTodaySpend } from "@/lib/ai/usage";
import { createClient } from "@/lib/supabase/server";
import type { SubjectId } from "@/lib/database.types";

/**
 * Ověřený uživatel pro aktuální request (jinak přesměrování na login).
 * getClaims() ověří podpis tokenu lokálně (bez dalšího dotazu na Supabase Auth při každém kliknutí);
 * u starších projektů se symetrickým klíčem sám spadne zpět na ověření přes server.
 */
export const requireUser = cache(async () => {
  const supabase = await createClient();
  const { data, error } = await supabase.auth.getClaims();
  const id = data?.claims?.sub;
  if (error || !id) redirect("/login");
  return { supabase, user: { id } };
});

export const getProfile = cache(async () => {
  const { supabase, user } = await requireUser();
  const { data } = await supabase.from("profiles").select("*").eq("id", user.id).single();
  return data;
});

export const getSubjects = cache(async () => {
  const { supabase } = await requireUser();
  const { data, error } = await supabase.from("subjects").select("*").order("sort");
  if (error) throw error;
  return data;
});

export async function getSubject(id: string) {
  const subjects = await getSubjects();
  return subjects.find((s) => s.id === id) ?? null;
}

export const getTopics = cache(async (subjectId?: SubjectId) => {
  const { supabase } = await requireUser();
  let q = supabase.from("topics").select("*").order("sort").order("created_at");
  if (subjectId) q = q.eq("subject_id", subjectId);
  const { data, error } = await q;
  if (error) throw error;
  return data;
});

export const getProgress = cache(async () => {
  const { supabase } = await requireUser();
  const { data, error } = await supabase.from("user_progress").select("*");
  if (error) throw error;
  return data;
});

export const getExamDates = cache(async () => {
  const { supabase } = await requireUser();
  const { data, error } = await supabase.from("exam_dates").select("*").order("exam_at");
  if (error) throw error;
  return data;
});

export async function getTasksForDate(date: string) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("study_tasks")
    .select("*")
    .eq("due_date", date)
    .order("done_at", { nullsFirst: true })
    .order("created_at");
  if (error) throw error;
  return data;
}

export async function getRecentAttempts(limit = 5) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("attempts")
    .select("*")
    .order("created_at", { ascending: false })
    .limit(limit);
  if (error) throw error;
  return data;
}

// ---------------------------------------------------------------------------
// Fáze 2 – studijní systém
// ---------------------------------------------------------------------------
export async function getTopic(id: string) {
  const { supabase } = await requireUser();
  const { data } = await supabase.from("topics").select("*").eq("id", id).maybeSingle();
  return data;
}

export async function getQuestions(topicId: string) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("questions")
    .select("*, answers(id, body, is_reference)")
    .eq("topic_id", topicId)
    .order("created_at");
  if (error) throw error;
  return data.map(({ answers, ...q }) => ({
    ...q,
    reference: answers.find((a) => a.is_reference)?.body ?? null,
  }));
}

export async function getFlashcards(topicId: string) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase.from("flashcards").select("*").eq("topic_id", topicId).order("created_at");
  if (error) throw error;
  return data;
}

export async function getMaterials(topicId: string) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("materials")
    .select("*")
    .eq("topic_id", topicId)
    .order("created_at", { ascending: false });
  if (error) throw error;

  const paths = data.map((m) => m.storage_path).filter((p): p is string => !!p);
  const urls = new Map<string, string>();
  if (paths.length) {
    const { data: signed } = await supabase.storage.from("materials").createSignedUrls(paths, 60 * 60);
    for (const s of signed ?? []) if (s.path && s.signedUrl) urls.set(s.path, s.signedUrl);
  }
  return data.map((m) => ({ ...m, url: m.storage_path ? (urls.get(m.storage_path) ?? null) : null }));
}

/** Kdy jsi začal procvičovat (start cesty k maturitě). */
export async function getFirstAttemptAt() {
  const { supabase } = await requireUser();
  const { data } = await supabase.from("attempts").select("created_at").order("created_at").limit(1);
  return data?.[0]?.created_at ?? null;
}

export async function getTopicAttempts(topicId: string, limit = 30) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("attempts")
    .select("*")
    .eq("topic_id", topicId)
    .order("created_at", { ascending: false })
    .limit(limit);
  if (error) throw error;
  return data;
}

export async function getTestRuns({ topicId, limit = 10 }: { topicId?: string; limit?: number } = {}) {
  const { supabase } = await requireUser();
  let q = supabase
    .from("test_runs")
    .select("*")
    .not("finished_at", "is", null)
    .order("finished_at", { ascending: false })
    .limit(limit);
  if (topicId) q = q.eq("topic_id", topicId);
  const { data, error } = await q;
  if (error) throw error;
  return data;
}

export async function getDueFlashcards({
  topicId,
  topicIds,
  limit = 100,
}: { topicId?: string; topicIds?: string[]; limit?: number } = {}) {
  const { supabase } = await requireUser();
  let q = supabase
    .from("flashcards")
    .select("*")
    .lte("due_at", new Date().toISOString())
    .order("due_at")
    .limit(limit);
  if (topicId) q = q.eq("topic_id", topicId);
  else if (topicIds) q = q.in("topic_id", topicIds.length ? topicIds : ["00000000-0000-0000-0000-000000000000"]);
  const { data, error } = await q;
  if (error) throw error;
  return data;
}

export const countDueFlashcards = cache(async () => {
  const { supabase } = await requireUser();
  const { count } = await supabase
    .from("flashcards")
    .select("id", { count: "exact", head: true })
    .lte("due_at", new Date().toISOString());
  return count ?? 0;
});

/**
 * Supabase vrací z jednoho dotazu nejvýš 1000 řádků – u počítání otázek a kartiček
 * (stovky témat z Notionu + balíčky) by čísla tiše přestala sedět. Proto stránkujeme.
 */
async function selectAllTopicIds(table: "questions" | "flashcards" | "materials") {
  const { supabase } = await requireUser();
  const PAGE = 1000;
  const rows: { topic_id: string | null }[] = [];
  for (let from = 0; from < 50_000; from += PAGE) {
    const { data, error } = await supabase.from(table).select("topic_id").order("id").range(from, from + PAGE - 1);
    if (error || !data) break;
    rows.push(...data);
    if (data.length < PAGE) break;
  }
  return rows;
}

export async function getTopicCounts() {
  const [q, c, m] = await Promise.all([
    selectAllTopicIds("questions"),
    selectAllTopicIds("flashcards"),
    selectAllTopicIds("materials"),
  ]);
  const count = (rows: { topic_id: string | null }[]) => {
    const map = new Map<string, number>();
    for (const r of rows) if (r.topic_id) map.set(r.topic_id, (map.get(r.topic_id) ?? 0) + 1);
    return map;
  };
  return { questions: count(q), cards: count(c), materials: count(m) };
}

/** Témata předmětu s texty otázek, kartiček a názvy materiálů – pro import balíčků bez duplicit. */
export async function loadExistingTopics(subjectId: SubjectId) {
  const { supabase } = await requireUser();
  const { data: topics, error } = await supabase.from("topics").select("id, title, sort").eq("subject_id", subjectId);
  if (error) throw error;
  const ids = (topics ?? []).map((t) => t.id);

  const PAGE = 1000;
  async function all<T>(fetchPage: (from: number, to: number) => PromiseLike<{ data: T[] | null; error: unknown }>) {
    const rows: T[] = [];
    for (let from = 0; ids.length && from < 50_000; from += PAGE) {
      const { data, error: e } = await fetchPage(from, from + PAGE - 1);
      if (e) throw e;
      rows.push(...(data ?? []));
      if ((data ?? []).length < PAGE) break;
    }
    return rows;
  }
  const [questions, cards, materials] = await Promise.all([
    all((f, t) => supabase.from("questions").select("topic_id, prompt").in("topic_id", ids).order("id").range(f, t)),
    all((f, t) => supabase.from("flashcards").select("topic_id, front").in("topic_id", ids).order("id").range(f, t)),
    all((f, t) => supabase.from("materials").select("topic_id, title").in("topic_id", ids).order("id").range(f, t)),
  ]);
  const group = <T extends { topic_id: string | null }>(rows: T[], pick: (r: T) => string) => {
    const map = new Map<string, string[]>();
    for (const r of rows) if (r.topic_id) map.set(r.topic_id, [...(map.get(r.topic_id) ?? []), pick(r)]);
    return map;
  };
  const q = group(questions, (r) => r.prompt);
  const c = group(cards, (r) => r.front);
  const m = group(materials, (r) => r.title);
  const existing = (topics ?? []).map((t) => ({
    id: t.id,
    title: t.title,
    sort: t.sort,
    questionPrompts: q.get(t.id) ?? [],
    cardFronts: c.get(t.id) ?? [],
    materialTitles: m.get(t.id) ?? [],
  }));
  return { supabase, existing };
}

/** Kolik témat z daného seznamu názvů už uživatel má (podle předmětu). */
export async function getTopicTitlesBySubject() {
  const { supabase } = await requireUser();
  const { data } = await supabase.from("topics").select("subject_id, title");
  const map = new Map<SubjectId, Set<string>>();
  for (const t of data ?? []) {
    const key = t.subject_id as SubjectId;
    if (!map.has(key)) map.set(key, new Set());
    map.get(key)!.add(t.title.replace(/\s+/g, " ").trim().toLowerCase());
  }
  return map;
}

// ---------------------------------------------------------------------------
// Fáze 3 – AI
// ---------------------------------------------------------------------------
export const getAiStatus = cache(async () => {
  const { supabase } = await requireUser();
  const profile = await getProfile();
  const configured = isAiConfigured();
  const spent = configured ? await getTodaySpend(supabase) : 0;
  const limit = Number(profile?.ai_daily_limit_usd ?? 1);
  const provider = configured ? getProvider() : null;
  return {
    configured,
    provider: provider?.name ?? null,
    model: provider?.model ?? null,
    enabled: profile?.ai_enabled ?? true,
    /** Jde AI teď použít? (klíč + zapnuto + nevyčerpaný limit) */
    available: configured && (profile?.ai_enabled ?? true) && spent < limit,
    spent,
    limit,
  };
});

export async function getConversations(limit = 30) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("ai_conversations")
    .select("*")
    .order("updated_at", { ascending: false })
    .limit(limit);
  if (error) throw error;
  return data;
}

export async function getConversation(id: string) {
  const { supabase } = await requireUser();
  const { data: conversation } = await supabase.from("ai_conversations").select("*").eq("id", id).maybeSingle();
  if (!conversation) return null;
  const { data: messages, error } = await supabase
    .from("ai_messages")
    .select("*")
    .eq("conversation_id", id)
    .order("created_at");
  if (error) throw error;
  return { conversation, messages };
}

export async function getAiUsageSummary(days = 30) {
  const { supabase } = await requireUser();
  const since = new Date(Date.now() - days * 86_400_000).toISOString();
  const { data, error } = await supabase.from("ai_usage").select("feature, cost_usd, input_tokens, output_tokens").gte("created_at", since);
  if (error) throw error;
  const byFeature = new Map<string, { cost: number; calls: number }>();
  for (const r of data) {
    const key = r.feature.replace(/^(tutor|generate)_.*/, "$1");
    const cur = byFeature.get(key) ?? { cost: 0, calls: 0 };
    cur.cost += Number(r.cost_usd);
    cur.calls += 1;
    byFeature.set(key, cur);
  }
  return {
    total: data.reduce((a, r) => a + Number(r.cost_usd), 0),
    calls: data.length,
    byFeature: [...byFeature.entries()].map(([feature, v]) => ({ feature, ...v })).sort((a, b) => b.cost - a.cost),
  };
}

// ---------------------------------------------------------------------------
// Fáze 4 – plánování a statistiky
// ---------------------------------------------------------------------------
export async function getStudySessions(sinceISO: string) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("study_sessions")
    .select("started_at, minutes, subject_id, source")
    .gte("started_at", sinceISO)
    .order("started_at");
  if (error) throw error;
  return data;
}

export async function getFlashcardReviews(sinceISO: string) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("flashcard_reviews")
    .select("reviewed_at, rating, topic_id")
    .gte("reviewed_at", sinceISO)
    .order("reviewed_at");
  if (error) throw error;
  return data;
}

export async function getReadinessSnapshots(sinceDate: string) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("readiness_snapshots")
    .select("snap_date, overall, by_subject")
    .gte("snap_date", sinceDate)
    .order("snap_date");
  if (error) throw error;
  return data;
}

export async function getTasksBetween(fromDate: string, toDate: string) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("study_tasks")
    .select("id, title, minutes, due_date, done_at, subject_id, kind")
    .gte("due_date", fromDate)
    .lte("due_date", toDate)
    .order("created_at");
  if (error) throw error;
  return data;
}

export async function getFinishedTestRunsSince(sinceISO: string) {
  const { supabase } = await requireUser();
  const { data, error } = await supabase
    .from("test_runs")
    .select("finished_at, score, subject_id")
    .gte("finished_at", sinceISO)
    .order("finished_at");
  if (error) throw error;
  return data;
}

// ---------------------------------------------------------------------------
// Knížky
// ---------------------------------------------------------------------------
export async function getBookStates() {
  const { supabase } = await requireUser();
  const { data, error } = await supabase.from("book_states").select("*");
  if (error) throw error;
  return data;
}

export async function getBookState(slug: string) {
  const { supabase, user } = await requireUser();
  const { data, error } = await supabase.from("book_states").select("*").eq("slug", slug).maybeSingle();
  if (error) throw error;
  return { userId: user.id, state: data };
}
