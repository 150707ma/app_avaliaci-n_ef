-- =====================================================================
-- CAMBIO DE MODELO: entidade CENTRO EDUCATIVO
--  · CENTRO EDUCATIVO (Código centro, Nome, Concello)
--  · TRABALLAN EN (PROFESOR n–1 CENTRO), ESTUDAN EN (ALUMNOS n–1 CENTRO),
--    IMPÁRTESE EN (CLASES DIARIAS n–1 CENTRO), ORGANIZA (AVALIACIÓN n–1 CENTRO)
--  · Código centro entra na clave de CLASES DIARIAS e AVALIACIÓN, e por iso
--    tamén na de IMPARTE, ASISTEN A, PERTENCEN A e CONTÉN
--  · ALUMNOS: "Nome e apelidos" sepárase en Nome e Apelidos
--  · CLASES DIARIAS: novo atributo Tipo de clase
-- Os datos de exemplo pasan ao "Centro de exemplo" (99999999): non se perde nada.
-- =====================================================================

-- ---------- CENTRO ----------
create table centro_educativo (
  codigo_centro  text primary key,
  nome           text not null,
  concello       text not null
);
alter table centro_educativo enable row level security;
create policy "centros_compartidos" on centro_educativo for all to authenticated using (true) with check (true);
insert into centro_educativo values ('99999999', 'Centro de exemplo', 'Lugo');

-- ---------- PROFESOR — TRABALLAN EN ----------
alter table profesor add column codigo_centro text references centro_educativo (codigo_centro);
update profesor set codigo_centro = '99999999';
alter table profesor alter column codigo_centro set not null;

-- ---------- ALUMNOS — ESTUDAN EN, e Nome / Apelidos ----------
alter table alumnos add column nome text, add column apelidos text,
                    add column codigo_centro text references centro_educativo (codigo_centro);
update alumnos set nome = split_part(nome_apelidos, ' ', 1),
                   apelidos = trim(substr(nome_apelidos, length(split_part(nome_apelidos, ' ', 1)) + 1)),
                   codigo_centro = '99999999';
alter table alumnos alter column nome set not null, alter column apelidos set not null,
                    alter column codigo_centro set not null;
alter table alumnos drop column nome_apelidos;

-- ---------- CLASES DIARIAS — IMPÁRTESE EN, e Tipo de clase ----------
alter table imparte   drop constraint imparte_data_hora_grupo_fkey;
alter table asisten_a drop constraint asisten_a_data_hora_grupo_fkey;

alter table clases_diarias add column codigo_centro text references centro_educativo (codigo_centro),
                           add column tipo_de_clase text;
update clases_diarias set codigo_centro = '99999999',
  tipo_de_clase = case when obxectivo in ('Resistencia aeróbica', 'Velocidade de reacción') then 'Condición física'
                       when obxectivo = 'Saltos e coordinación' then 'Habilidades motrices'
                       else 'Xogos e deportes' end;
alter table clases_diarias alter column codigo_centro set not null, alter column tipo_de_clase set not null;
alter table clases_diarias drop constraint clases_diarias_pkey;
alter table clases_diarias add primary key (data_hora, grupo, codigo_centro);

alter table imparte add column codigo_centro text;
update imparte set codigo_centro = '99999999';
alter table imparte alter column codigo_centro set not null;
alter table imparte drop constraint imparte_pkey;
alter table imparte add primary key (dni_profe, data_hora, grupo, codigo_centro);
alter table imparte add foreign key (data_hora, grupo, codigo_centro) references clases_diarias (data_hora, grupo, codigo_centro);

alter table asisten_a add column codigo_centro text;
update asisten_a set codigo_centro = '99999999';
alter table asisten_a alter column codigo_centro set not null;
alter table asisten_a drop constraint asisten_a_pkey;
alter table asisten_a add primary key (dni_expediente, data_hora, grupo, codigo_centro);
alter table asisten_a add foreign key (data_hora, grupo, codigo_centro) references clases_diarias (data_hora, grupo, codigo_centro);

-- ---------- AVALIACIÓN — ORGANIZA ----------
alter table pertencen_a drop constraint pertencen_a_curso_academico_curso_fkey;
alter table conten      drop constraint conten_curso_academico_curso_fkey;

alter table avaliacion add column codigo_centro text references centro_educativo (codigo_centro);
update avaliacion set codigo_centro = '99999999';
alter table avaliacion alter column codigo_centro set not null;
alter table avaliacion drop constraint avaliacion_pkey;
alter table avaliacion add primary key (curso_academico, curso, codigo_centro);

alter table pertencen_a add column codigo_centro text;
update pertencen_a set codigo_centro = '99999999';
alter table pertencen_a alter column codigo_centro set not null;
alter table pertencen_a drop constraint pertencen_a_pkey;
alter table pertencen_a add primary key (nome_proba, curso_academico, curso, codigo_centro, trimestre);
alter table pertencen_a add foreign key (curso_academico, curso, codigo_centro) references avaliacion (curso_academico, curso, codigo_centro);

alter table conten add column codigo_centro text;
update conten set codigo_centro = '99999999';
alter table conten alter column codigo_centro set not null;
alter table conten drop constraint conten_pkey;
alter table conten add primary key (curso_academico, numero, curso, codigo_centro);
alter table conten add foreign key (curso_academico, curso, codigo_centro) references avaliacion (curso_academico, curso, codigo_centro);

-- ---------- REGRAS DE ACCESO ----------
create function public.meu_centro() returns text
language sql stable security definer set search_path = public
as $$ select codigo_centro from profesor where lower(correo) = lower(auth.jwt() ->> 'email') $$;

-- A programación (CLASES DIARIAS) ven todos os profes que teñen ese grupo no seu centro
-- (o titular e o de prácticas ou apoio que se uniu ao grupo)
drop policy "ver_as_miñas_clases" on clases_diarias;
drop policy "cambiar_as_miñas_clases" on clases_diarias;
drop policy "crear_clases" on clases_diarias;
create policy "clases_dos_meus_grupos" on clases_diarias for all to authenticated
  using (codigo_centro = public.meu_centro()
         and exists (select 1 from rexistra r where r.dni_profe = public.meu_dni() and r.grupo = clases_diarias.grupo))
  with check (codigo_centro = public.meu_centro());

drop policy "dar_de_alta_alumnos" on alumnos;
create policy "dar_de_alta_alumnos" on alumnos for insert to authenticated with check (codigo_centro = public.meu_centro());

-- ---------- UNIRSE A UN GRUPO DO CENTRO (profe de prácticas, apoio…) ----------
-- Grupos que xa ten algún profe do meu centro este curso
create function public.grupos_do_meu_centro(p_curso text)
returns table (grupo text, alumnos bigint, profes text)
language sql stable security definer set search_path = public
as $$
  select r.grupo, count(distinct r.dni_expediente), string_agg(distinct p.nome, ', ')
  from rexistra r join profesor p on p.dni = r.dni_profe
  where p.codigo_centro = public.meu_centro() and r.curso_academico = p_curso
  group by r.grupo order by r.grupo
$$;

-- Ligarme ao alumnado dese grupo (REXISTRA) e ás súas clases xa programadas (IMPARTE coa miña función)
create function public.unirme_ao_grupo(p_grupo text, p_curso text, p_funcion text)
returns integer
language plpgsql security definer set search_path = public
as $$
declare
  eu text := public.meu_dni();
  centro_meu text := public.meu_centro();
  n integer;
begin
  if eu is null then raise exception 'primeiro completa os teus datos de profesor/a'; end if;
  if p_funcion not in ('Titular', 'Substituto', 'Apoio', 'Prácticas') then raise exception 'función non válida'; end if;
  insert into rexistra (dni_profe, dni_expediente, curso_academico, grupo)
    select distinct eu, r.dni_expediente, r.curso_academico, r.grupo
    from rexistra r join profesor p on p.dni = r.dni_profe
    where p.codigo_centro = centro_meu and r.grupo = p_grupo and r.curso_academico = p_curso
  on conflict do nothing;
  get diagnostics n = row_count;
  insert into imparte (dni_profe, data_hora, grupo, codigo_centro, funcion)
    select eu, c.data_hora, c.grupo, c.codigo_centro, p_funcion
    from clases_diarias c where c.codigo_centro = centro_meu and c.grupo = p_grupo
  on conflict do nothing;
  return n;
end
$$;

revoke execute on function public.meu_centro() from public, anon;
revoke execute on function public.grupos_do_meu_centro(text) from public, anon;
revoke execute on function public.unirme_ao_grupo(text, text, text) from public, anon;
grant execute on function public.meu_centro() to authenticated;
grant execute on function public.grupos_do_meu_centro(text) to authenticated;
grant execute on function public.unirme_ao_grupo(text, text, text) to authenticated;
