-- 「全問リセット」ボタンで自分の回答を消せるようにする
create policy "自分の進捗のみ削除" on public.progress
  for delete using (auth.uid() = user_id);
