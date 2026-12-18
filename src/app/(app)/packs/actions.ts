"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import type { ActionState } from "../actions";
import { getPack } from "@/content";
import { chunkText } from "@/lib/chunking";
import { loadExistingTopics } from "@/lib/dal";
import { noteTitle, planPackImport, questionRow } from "@/lib/packs";

function fail(error: unknown): ActionState {
  console.error(error);
  return { error: "Import se nepovedl. Zkus to znovu – co už se naimportovalo, se nezdvojí." };
}

/** Naimportuje balíček (jen chybějící části). Opakovatelné. */
export async function importPack(_: ActionState, formData: FormData): Promise<ActionState> {
  const id = z.string().max(100).safeParse(formData.get("pack_id"));
  const pack = id.success ? getPack(id.data) : undefined;
  if (!pack) return { error: "Balíček nenalezen." };

  const { supabase, existing } = await loadExistingTopics(pack.subject);
  const plan = planPackImport(pack, existing);

  // Nová témata řadit za ta stávající.
  let sort = existing.length ? Math.max(...existing.map((t) => t.sort)) + 1 : 0;

  for (const t of plan.topics) {
    let topicId = t.existingId;
    if (!topicId) {
      const { data, error } = await supabase
        .from("topics")
        .insert({
          subject_id: pack.subject,
          title: t.topic.title,
          description: t.topic.description ?? pack.title,
          difficulty: Math.min(5, Math.max(1, t.topic.difficulty ?? 3)),
          sort: sort++,
        })
        .select("id")
        .single();
      if (error) return fail(error);
      topicId = data.id;
    }

    if (t.addNote && t.topic.note) {
      const { data: mat, error } = await supabase
        .from("materials")
        .insert({
          subject_id: pack.subject,
          topic_id: topicId,
          title: noteTitle(t.topic.title),
          kind: "note",
          content: t.topic.note,
          status: "ready",
          processed_at: new Date().toISOString(),
        })
        .select("id")
        .single();
      if (error) return fail(error);
      const chunks = chunkText(t.topic.note);
      if (chunks.length) {
        const { error: cErr } = await supabase
          .from("material_chunks")
          .insert(chunks.map((content, idx) => ({ material_id: mat.id, topic_id: topicId, subject_id: pack.subject, idx, content })));
        if (cErr) return fail(cErr);
      }
    }

    if (t.questions.length) {
      const built = t.questions.map(questionRow);
      const { data, error } = await supabase
        .from("questions")
        .insert(built.map((b) => ({ ...b.row, topic_id: topicId })))
        .select("id");
      if (error) return fail(error);
      const answers = data.flatMap((q, i) => (built[i].reference ? [{ question_id: q.id, body: built[i].reference! }] : []));
      if (answers.length) {
        const { error: aErr } = await supabase.from("answers").insert(answers);
        if (aErr) return fail(aErr);
      }
    }

    if (t.cards.length) {
      const { error } = await supabase
        .from("flashcards")
        .insert(t.cards.map(([front, back]) => ({ topic_id: topicId, front, back })));
      if (error) return fail(error);
    }
  }

  revalidatePath("/packs");
  revalidatePath("/subjects", "layout");
  revalidatePath("/dashboard");
  revalidatePath("/review");
  return { ok: true };
}
