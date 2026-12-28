"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import { requireUser } from "@/lib/dal";

const schema = z.object({
  minutes: z.number().int().min(1).max(180),
  subject: z.enum(["cj", "en", "it", "ma"]).nullable(),
});

/** Zapíše minuty ze soustředění do odučeného času. */
export async function logFocus(input: z.infer<typeof schema>) {
  const parsed = schema.safeParse(input);
  if (!parsed.success) return false;
  const { supabase } = await requireUser();
  const { error } = await supabase
    .from("study_sessions")
    .insert({ minutes: parsed.data.minutes, subject_id: parsed.data.subject, source: "timer", note: "Soustředění" });
  if (error) {
    console.error(error);
    return false;
  }
  revalidatePath("/stats");
  revalidatePath("/dashboard");
  return true;
}
