-- Beware Gators: SUPORTE (relatos de bug e opiniões dos jogadores, pelo botão do menu inicial)
-- Cole tudo no Supabase > SQL Editor > New query > Run. Pode rodar de novo sem problema: não apaga nada.
-- A tabela fica trancada (RLS sem políticas): o jogo só consegue enviar, nunca ler. Para ler, use a consulta 11 do consultas.sql.

create extension if not exists pgcrypto with schema extensions;

create table if not exists public.feedback (
  id          bigint generated always as identity primary key,
  token_hash  text not null,                          -- sha256 do token guardado no navegador do jogador
  created_at  timestamptz not null default now(),
  kind        text not null,                          -- bug ou opiniao
  message     text not null,
  info        jsonb not null default '{}'             -- versão do jogo, melhor wave, personagem, navegador e tamanho da tela
);
create index if not exists feedback_player on public.feedback (token_hash, created_at);
create index if not exists feedback_date on public.feedback (created_at);

alter table public.feedback enable row level security;
revoke all on public.feedback from anon, authenticated;

create or replace function public.send_feedback(p_token text, p_kind text, p_message text, p_info jsonb)
returns void
language plpgsql security definer set search_path = public, extensions as $$
declare
  h text; msg text := trim(coalesce(p_message, ''));
begin
  if p_token is null or length(p_token) < 32 or length(p_token) > 128 then raise exception 'token_invalido'; end if;
  if p_kind is null or p_kind not in ('bug', 'opiniao') then raise exception 'tipo_invalido'; end if;
  if length(msg) < 5 then raise exception 'texto_curto'; end if;
  if length(msg) > 1000 then raise exception 'texto_longo'; end if;
  if p_info is null or jsonb_typeof(p_info) <> 'object' or length(p_info::text) > 1000 then p_info := '{}'; end if;
  h := encode(digest(p_token, 'sha256'), 'hex');
  if exists (select 1 from public.feedback where token_hash = h and created_at > now() - interval '20 seconds') then raise exception 'devagar'; end if;
  if (select count(*) from public.feedback where token_hash = h and created_at > now() - interval '1 day') >= 10
     or (select count(*) from public.feedback where created_at > now() - interval '1 day') >= 1000 then raise exception 'limite_do_dia'; end if;
  insert into public.feedback (token_hash, kind, message, info) values (h, p_kind, msg, p_info);
end $$;

revoke all on function public.send_feedback(text, text, text, jsonb) from public;
grant execute on function public.send_feedback(text, text, text, jsonb) to anon, authenticated;
