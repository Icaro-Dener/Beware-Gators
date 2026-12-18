-- Beware Gators: RESET DA PROGRESSÃO de todos os jogadores (dezembro de 2026). O RANKING NÃO MUDA.
-- Cole tudo no Supabase > SQL Editor > New query > Run. Rode antes de publicar o index.html novo.
--
-- ZERA:     progress (conquistas, caudas, missões, desbloqueios) e discoveries (Jacarepédia).
-- NÃO TOCA: players (ranking e apelidos), runs (histórico de partidas), milestones (marcos) e feedback (suporte).
--
-- Antes de apagar, guarda tudo em progress_antes_reset e discoveries_antes_reset.
-- Rodar de novo não apaga nada: se a cópia já existe, o reset é pulado.
-- Não rode mais o progresso.sql nem o jacarepedia.sql depois deste: eles religam as funções antigas.

begin;

lock table public.progress, public.discoveries in access exclusive mode;

-- ================= 1) CÓPIA DE SEGURANÇA E LIMPEZA (só na primeira vez) =================
do $$
begin
  if to_regclass('public.progress_antes_reset') is not null then
    raise notice 'O reset já foi feito antes: nada foi apagado agora.';
    return;
  end if;
  create table public.progress_antes_reset    as select * from public.progress;
  create table public.discoveries_antes_reset as select * from public.discoveries;
  alter table public.progress_antes_reset    enable row level security;
  alter table public.discoveries_antes_reset enable row level security;
  revoke all on public.progress_antes_reset, public.discoveries_antes_reset from anon, authenticated;
  if (select count(*) from public.progress_antes_reset) <> (select count(*) from public.progress)
     or (select count(*) from public.discoveries_antes_reset) <> (select count(*) from public.discoveries) then
    raise exception 'a cópia não bateu: nada foi apagado';
  end if;
  delete from public.discoveries;
  delete from public.progress;
end $$;

-- ================= 2) FUNÇÕES NOVAS (o jogo novo usa estas) =================
create or replace function public.save_progress2(p_token text, p_flags text[], p_stats jsonb)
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

create or replace function public.get_progress2(p_token text)
returns table (flags text[], stats jsonb)
language sql security definer set search_path = public, extensions as $$
  select p.flags, p.stats from public.progress p
  where p.token_hash = encode(digest(p_token, 'sha256'), 'hex');
$$;

create or replace function public.discover2(p_token text, p_enemies text[])
returns int
language plpgsql security definer set search_path = public, extensions as $$
declare
  h text; n int;
begin
  if p_token is null or length(p_token) < 32 or length(p_token) > 128 then raise exception 'token_invalido'; end if;
  if p_enemies is null or cardinality(p_enemies) = 0 then return 0; end if;
  if cardinality(p_enemies) > 60 then raise exception 'lista_grande'; end if;
  if exists (select 1 from unnest(p_enemies) x where x !~ '^[a-z][a-zA-Z0-9_]{1,23}$') then raise exception 'jacare_invalido'; end if;
  h := encode(digest(p_token, 'sha256'), 'hex');
  if (select count(*) from public.discoveries where token_hash = h) >= 200 then return 0; end if;   -- teto por jogador
  insert into public.discoveries (token_hash, enemy)
  select h, x from (select distinct unnest(p_enemies) as x) u
  on conflict do nothing;
  get diagnostics n = row_count;
  return n;
end $$;

create or replace function public.get_discoveries2(p_token text)
returns table (enemy text, found_at timestamptz)
language sql security definer set search_path = public, extensions as $$
  select d.enemy, d.found_at from public.discoveries d
  where d.token_hash = encode(digest(p_token, 'sha256'), 'hex')
  order by d.found_at;
$$;

revoke all on function public.save_progress2(text, text[], jsonb) from public;
revoke all on function public.get_progress2(text) from public;
revoke all on function public.discover2(text, text[]) from public;
revoke all on function public.get_discoveries2(text) from public;
grant execute on function public.save_progress2(text, text[], jsonb) to anon, authenticated;
grant execute on function public.get_progress2(text) to anon, authenticated;
grant execute on function public.discover2(text, text[]) to anon, authenticated;
grant execute on function public.get_discoveries2(text) to anon, authenticated;

-- ================= 3) DESLIGA AS ANTIGAS =================
-- Um jogo antigo ainda aberto mandaria o progresso velho de volta: sem permissão, a chamada falha e nada é gravado.
revoke all on function public.save_progress(text, text[], jsonb) from public, anon, authenticated;
revoke all on function public.get_progress(text) from public, anon, authenticated;
revoke all on function public.discover(text, text[]) from public, anon, authenticated;
revoke all on function public.get_discoveries(text) from public, anon, authenticated;

commit;

-- ================= CONFERIR =================
select (select count(*) from public.progress)                as progresso_agora,
       (select count(*) from public.progress_antes_reset)    as progresso_guardado,
       (select count(*) from public.discoveries)             as jacares_agora,
       (select count(*) from public.discoveries_antes_reset) as jacares_guardados,
       (select count(*) from public.players)                 as ranking_intacto;
