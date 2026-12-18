-- ATENÇÃO: depois do reset-progresso.sql, NÃO rode mais este arquivo (ele religa as funções antigas, e jogos velhos devolveriam o progresso zerado).
-- Gator Shooter: metaprogressão individual (desbloqueios da Jacarélandia, chefões encontrados, conquistas)
-- Cole tudo no Supabase > SQL Editor > New query > Run. Pode rodar de novo sem problema.
-- Usa o mesmo token secreto do ranking (o servidor guarda só o hash); funciona mesmo sem apelido.
-- A tabela fica trancada (RLS sem políticas): o jogo só fala com ela pelas 2 funções abaixo.
-- Só soma: flags novas entram, números só sobem (nada é apagado nem diminuído).

create extension if not exists pgcrypto with schema extensions;

create table if not exists public.progress (
  token_hash  text primary key,                     -- sha256 do token guardado no navegador do jogador
  flags       text[] not null default '{}',         -- run1, shop1, b_acu (chegou), k_acu (venceu), c_billy (jogou), a_k100 (conquista)...
  stats       jsonb  not null default '{}',         -- runs, kills, wave, buys, teeth, bossWins
  updated_at  timestamptz not null default now()
);

alter table public.progress enable row level security;
revoke all on public.progress from anon, authenticated;

-- junta o que o jogo mandou com o que já está guardado
create or replace function public.save_progress(p_token text, p_flags text[], p_stats jsonb)
returns void
language plpgsql security definer set search_path = public, extensions as $$
declare
  h text; old public.progress; f text[]; st jsonb; k text; v numeric;
begin
  if p_token is null or length(p_token) < 32 or length(p_token) > 128 then raise exception 'token_invalido'; end if;
  if p_flags is null then p_flags := '{}'; end if;
  if cardinality(p_flags) > 600 then raise exception 'lista_grande'; end if;
  if exists (select 1 from unnest(p_flags) x where x !~ '^[a-z][a-zA-Z0-9_]{1,31}$') then raise exception 'flag_invalida'; end if;
  if p_stats is null or jsonb_typeof(p_stats) <> 'object' then p_stats := '{}'; end if;
  h := encode(digest(p_token, 'sha256'), 'hex');
  select * into old from public.progress where token_hash = h;
  if found and old.updated_at > now() - interval '2 seconds' then return; end if;   -- devagar
  f := array(select distinct x from unnest(coalesce(old.flags, '{}') || p_flags) x order by 1);
  if cardinality(f) > 600 then return; end if;
  st := coalesce(old.stats, '{}');
  for k, v in select key, case when jsonb_typeof(value) = 'number' then value::text::numeric else null end from jsonb_each(p_stats) loop
    if k !~ '^[a-zA-Z][a-zA-Z0-9_]{0,23}$' or v is null or v < 0 or v > 100000000 then continue; end if;
    st := jsonb_set(st, array[k], to_jsonb(greatest(coalesce((st ->> k)::numeric, 0), floor(v))));
  end loop;
  insert into public.progress (token_hash, flags, stats, updated_at) values (h, f, st, now())
  on conflict (token_hash) do update set flags = excluded.flags, stats = excluded.stats, updated_at = now();
end $$;

-- o progresso desse jogador
create or replace function public.get_progress(p_token text)
returns table (flags text[], stats jsonb)
language sql security definer set search_path = public, extensions as $$
  select p.flags, p.stats from public.progress p
  where p.token_hash = encode(digest(p_token, 'sha256'), 'hex');
$$;

revoke all on function public.save_progress(text, text[], jsonb) from public;
revoke all on function public.get_progress(text) from public;
grant execute on function public.save_progress(text, text[], jsonb) to anon, authenticated;
grant execute on function public.get_progress(text) to anon, authenticated;
