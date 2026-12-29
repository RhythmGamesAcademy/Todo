-- 既存DB向け Discordユーザー紐付け 追加マイグレーション。
-- users.discord_user_id は Discord のユーザーID（17〜19桁の数字）。NULL は未紐付け。
-- 再実行可能なため、検証環境で確認後に本番DBへ同じコマンドを実行する。

BEGIN;

ALTER TABLE public.users
  ADD COLUMN IF NOT EXISTS discord_user_id TEXT;

COMMIT;
