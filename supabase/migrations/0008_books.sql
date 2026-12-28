-- Knížky: stav čtení, pozice ve čtečce, záložky a podtržené citáty (jeden řádek na dílo a uživatele).
create table public.book_states (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  slug text not null check (char_length(slug) between 1 and 80),
  status smallint not null default 0 check (status between 0 and 3),
  pos real not null default 0 check (pos between 0 and 1),
  section text not null default '',
  bookmarks jsonb not null default '[]'::jsonb check (jsonb_typeof(bookmarks) = 'array'),
  marks jsonb not null default '[]'::jsonb check (jsonb_typeof(marks) = 'array'),
  own_file text,
  read_at timestamptz,
  updated_at timestamptz not null default now(),
  primary key (user_id, slug)
);

alter table public.book_states enable row level security;
create policy "book_states: vlastní řádky" on public.book_states for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
grant select, insert, update, delete on public.book_states to authenticated;
