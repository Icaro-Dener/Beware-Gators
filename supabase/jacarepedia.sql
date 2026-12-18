-- ATENÇÃO: depois do reset-progresso.sql, NÃO rode mais este arquivo (ele religa as funções antigas, e jogos velhos devolveriam o progresso zerado).
-- Gator Shooter: jacarés descobertos na Jacarepédia (1 linha por jogador e jacaré)
-- Cole tudo no Supabase > SQL Editor > New query > Run. Pode rodar de novo sem problema.
-- Usa o mesmo token secreto do ranking (o servidor guarda só o hash); funciona mesmo sem apelido.
-- A tabela fica trancada (RLS sem políticas): o jogo só fala com ela pelas 2 funções abaixo.

create extension if not exists pgcrypto with schema extensions;

create table if not exists public.discoveries (
  token_hash  text not null,                        -- sha256 do token guardado no navegador do jogador
  enemy       text not null,                        -- id do jacaré (basic, tank, croc, blade, acu...)
  found_at    timestamptz not null default now(),
  primary key (token_hash, enemy)
);

alter table public.discoveries enable row level security;
revoke all on public.discoveries from anon, authenticated;

-- registra jacarés descobertos (ignora os que já estavam lá); devolve quantos eram novos
create or replace function public.discover(p_token text, p_enemies text[])
returns int
language plpgsql security definer set search_path = public, extensions as $$
declare
  h text; n int;
begin
  if p_token is null or length(p_token) < 32 or length(p_token) > 128 then raise exception 'token_invalido'; end if;
  if p_enemies is null or cardinality(p_enemies) = 0 then return 0; end if;
  if cardinality(p_enemies) > 60 then raise exception 'lista_grande'; end if;
  if exists (select 1 from unnest(p_enemies) x where x !~ '^[a-z][a-z0-9_]{1,23}$') then raise exception 'jacare_invalido'; end if;
  h := encode(digest(p_token, 'sha256'), 'hex');
  if (select count(*) from public.discoveries where token_hash = h) >= 200 then return 0; end if;   -- teto por jogador
  insert into public.discoveries (token_hash, enemy)
  select h, x from (select distinct unnest(p_enemies) as x) u
  on conflict do nothing;
  get diagnostics n = row_count;
  return n;
end $$;

-- os jacarés que esse jogador já descobriu
create or replace function public.get_discoveries(p_token text)
returns table (enemy text, found_at timestamptz)
language sql security definer set search_path = public, extensions as $$
  select d.enemy, d.found_at from public.discoveries d
  where d.token_hash = encode(digest(p_token, 'sha256'), 'hex')
  order by d.found_at;
$$;

revoke all on function public.discover(text, text[]) from public;
revoke all on function public.get_discoveries(text) from public;
grant execute on function public.discover(text, text[]) to anon, authenticated;
grant execute on function public.get_discoveries(text) to anon, authenticated;
