// Ručně udržované typy podle supabase/migrations. Při změně schématu aktualizuj i tady
// (nebo přegeneruj: npx supabase gen types typescript --project-id gvnancmcyilrojdmpxje).

type Table<Row, Required extends keyof Row = never, Rel extends unknown[] = []> = {
  Row: Row;
  Insert: Partial<Row> & Pick<Row, Required>;
  Update: Partial<Row>;
  Relationships: Rel;
};

export type SubjectId = "cj" | "en" | "it" | "ma";

export type Profile = {
  id: string;
  display_name: string | null;
  daily_minutes: number;
  theme: "dark" | "light" | "system";
  ai_enabled: boolean;
  ai_daily_limit_usd: number;
  /** Minuty na učení podle dne v týdnu, index 0 = pondělí … 6 = neděle. */
  minutes_by_weekday: number[];
  created_at: string;
  updated_at: string;
};

export type Subject = {
  id: SubjectId;
  name: string;
  short: string;
  description: string;
  color: string;
  sort: number;
};

export type Topic = {
  id: string;
  user_id: string;
  subject_id: SubjectId;
  title: string;
  description: string | null;
  difficulty: number;
  sort: number;
  created_at: string;
  updated_at: string;
};

export type Question = {
  id: string;
  user_id: string;
  topic_id: string;
  prompt: string;
  kind: "open" | "choice" | "numeric" | "oral";
  difficulty: number;
  source: string | null;
  options: string[] | null;
  correct_option: number | null;
  numeric_answer: number | null;
  tolerance: number;
  created_at: string;
  updated_at: string;
};

export type Answer = {
  id: string;
  user_id: string;
  question_id: string;
  body: string;
  criteria: unknown;
  is_reference: boolean;
  created_at: string;
  updated_at: string;
};

export type Material = {
  id: string;
  user_id: string;
  subject_id: SubjectId | null;
  topic_id: string | null;
  title: string;
  kind: "note" | "pdf" | "image" | "link";
  storage_path: string | null;
  content: string | null;
  status: "uploaded" | "processing" | "ready" | "error";
  mime_type: string | null;
  size_bytes: number | null;
  processed_at: string | null;
  error: string | null;
  created_at: string;
  updated_at: string;
};

export type MaterialChunk = {
  id: string;
  user_id: string;
  material_id: string;
  topic_id: string | null;
  subject_id: SubjectId | null;
  idx: number;
  content: string;
  created_at: string;
};

export type TutorMode = "explain" | "quiz" | "exam" | "correct";

export type AiConversation = {
  id: string;
  user_id: string;
  mode: TutorMode;
  subject_id: SubjectId | null;
  topic_id: string | null;
  title: string;
  created_at: string;
  updated_at: string;
};

export type AiSource = { material_id: string; title: string };

export type AiMessage = {
  id: string;
  user_id: string;
  conversation_id: string;
  role: "user" | "assistant";
  content: string;
  sources: AiSource[];
  created_at: string;
};

export type AiUsage = {
  id: string;
  user_id: string;
  feature: string;
  model: string;
  input_tokens: number;
  output_tokens: number;
  cache_read_tokens: number;
  cache_write_tokens: number;
  cost_usd: number;
  created_at: string;
};

export type Flashcard = {
  id: string;
  user_id: string;
  topic_id: string;
  front: string;
  back: string;
  stability: number;
  difficulty: number;
  reps: number;
  lapses: number;
  state: "new" | "learning" | "review" | "relearning";
  due_at: string;
  last_review_at: string | null;
  created_at: string;
  updated_at: string;
};

export type Attempt = {
  id: string;
  user_id: string;
  topic_id: string | null;
  question_id: string | null;
  flashcard_id: string | null;
  answer: string | null;
  score: number | null;
  completeness: number | null;
  confidence: number | null;
  duration_sec: number | null;
  graded_by: "self" | "auto" | "ai";
  test_run_id: string | null;
  created_at: string;
};

export type TestRun = {
  id: string;
  user_id: string;
  subject_id: SubjectId | null;
  topic_id: string | null;
  mode: "practice" | "timed";
  question_ids: string[];
  time_limit_sec: number | null;
  started_at: string;
  finished_at: string | null;
  score: number | null;
};

export type UserProgress = {
  user_id: string;
  topic_id: string;
  mastery: number;
  stability: number;
  attempts_count: number;
  last_studied_at: string | null;
  next_review_at: string | null;
  updated_at: string;
};

export type ExamDate = {
  id: string;
  user_id: string;
  subject_id: SubjectId | null;
  kind: "written" | "oral" | "other";
  label: string;
  exam_at: string;
  created_at: string;
};

export type StudyPlan = {
  id: string;
  user_id: string;
  plan_date: string;
  minutes_available: number;
  created_at: string;
};

export type StudyTask = {
  id: string;
  user_id: string;
  plan_id: string | null;
  topic_id: string | null;
  subject_id: SubjectId | null;
  title: string;
  kind: "study" | "review" | "test" | "custom";
  minutes: number;
  due_date: string;
  done_at: string | null;
  created_at: string;
};

export type StudySession = {
  id: string;
  user_id: string;
  subject_id: SubjectId | null;
  topic_id: string | null;
  started_at: string;
  minutes: number;
  note: string | null;
  source: "task" | "test" | "timer" | "manual";
  task_id: string | null;
  test_run_id: string | null;
};

export type FlashcardReview = {
  id: string;
  user_id: string;
  flashcard_id: string;
  topic_id: string | null;
  rating: 1 | 2 | 3 | 4;
  reviewed_at: string;
};

export type ReadinessSnapshot = {
  user_id: string;
  snap_date: string;
  overall: number;
  by_subject: Partial<Record<SubjectId, number>>;
};

export type Bookmark = { pos: number; section: string; text: string; at: number };
export type BookMark = { p: string; text: string; note: string; at: number };

/** Stav knížky: 0 nečteno, 1 čtu, 2 přečteno, 3 umím rozbor; pos = pozice ve čtečce 0–1. */
export type BookState = {
  user_id: string;
  slug: string;
  status: number;
  pos: number;
  section: string;
  bookmarks: Bookmark[];
  marks: BookMark[];
  /** Název vlastního nahraného PDF (převedený text je v soukromém úložišti). */
  own_file: string | null;
  read_at: string | null;
  updated_at: string;
};

export type Database = {
  public: {
    Tables: {
      profiles: Table<Profile, "id">;
      subjects: Table<Subject, "id" | "name" | "short" | "description" | "color">;
      topics: Table<Topic, "subject_id" | "title">;
      questions: Table<Question, "topic_id" | "prompt">;
      answers: Table<
        Answer,
        "question_id" | "body",
        [
          {
            foreignKeyName: "answers_question_id_fkey";
            columns: ["question_id"];
            isOneToOne: false;
            referencedRelation: "questions";
            referencedColumns: ["id"];
          },
        ]
      >;
      materials: Table<Material, "title">;
      material_chunks: Table<MaterialChunk, "material_id" | "idx" | "content">;
      flashcards: Table<Flashcard, "topic_id" | "front" | "back">;
      attempts: Table<Attempt>;
      user_progress: Table<UserProgress, "topic_id">;
      exam_dates: Table<ExamDate, "kind" | "label" | "exam_at">;
      study_plans: Table<StudyPlan, "plan_date">;
      study_tasks: Table<StudyTask, "title">;
      study_sessions: Table<StudySession>;
      test_runs: Table<TestRun, "question_ids">;
      ai_conversations: Table<AiConversation, "mode">;
      ai_messages: Table<AiMessage, "conversation_id" | "role" | "content">;
      ai_usage: Table<AiUsage, "feature" | "model">;
      flashcard_reviews: Table<FlashcardReview, "flashcard_id" | "rating">;
      book_states: Table<BookState, "slug">;
      readiness_snapshots: Table<ReadinessSnapshot, "snap_date" | "overall">;
    };
    Views: { [_ in never]: never };
    Functions: {
      search_material_chunks: {
        Args: { query: string; p_topic_id?: string | null; p_subject_id?: string | null; match_count?: number };
        Returns: { id: string; material_id: string; topic_id: string | null; title: string; content: string; rank: number }[];
      };
    };
    Enums: { [_ in never]: never };
    CompositeTypes: { [_ in never]: never };
  };
};
