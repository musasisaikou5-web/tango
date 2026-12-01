-- 単語帳の同期用テーブル。Supabase の SQL Editor に貼り付けて Run を押す。
create table if not exists public.vocab_progress (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  deck text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at bigint not null default 0,
  primary key (user_id, deck)
);
alter table public.vocab_progress enable row level security;
-- 自分の記録だけ読み書きできるようにする
drop policy if exists "read own" on public.vocab_progress;
drop policy if exists "insert own" on public.vocab_progress;
drop policy if exists "update own" on public.vocab_progress;
drop policy if exists "delete own" on public.vocab_progress;
create policy "read own" on public.vocab_progress for select using (auth.uid() = user_id);
create policy "insert own" on public.vocab_progress for insert with check (auth.uid() = user_id);
create policy "update own" on public.vocab_progress for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "delete own" on public.vocab_progress for delete using (auth.uid() = user_id);
