-- =====================================================================
-- Cada profe ve e garda só o SEU alumnado
-- Non cambia ningunha táboa nin columna: só as regras de seguridade (RLS)
-- e unha regra nova en PROFESOR (o correo non se pode repetir).
-- =====================================================================

-- O correo do profe é o que o liga co seu usuario: non pode haber dous iguais
create unique index profesor_correo_unico on profesor (lower(correo));

-- DNI do profe que ten a sesión iniciada (buscado polo seu correo)
create function public.meu_dni() returns text
language sql stable security definer set search_path = public
as $$ select dni from profesor where lower(correo) = lower(auth.jwt() ->> 'email') $$;

-- ¿Este alumno é dos meus? (ten unha fila en REXISTRA comigo)
create function public.e_meu_alumno(dni_alumno text) returns boolean
language sql stable security definer set search_path = public
as $$ select exists (select 1 from rexistra where dni_expediente = dni_alumno and dni_profe = public.meu_dni()) $$;

-- Quitamos a regra xeral "calquera profe con sesión ve todo" das táboas persoais
drop policy "profesorado_con_sesion" on profesor;
drop policy "profesorado_con_sesion" on alumnos;
drop policy "profesorado_con_sesion" on rexistra;
drop policy "profesorado_con_sesion" on clases_diarias;
drop policy "profesorado_con_sesion" on imparte;
drop policy "profesorado_con_sesion" on asisten_a;
drop policy "profesorado_con_sesion" on realizan;
drop policy "profesorado_con_sesion" on avalianse;

-- PROFESOR: cada profe ve e cambia só a súa propia fila (e créaa a primeira vez que entra)
create policy "o_meu_perfil" on profesor for all to authenticated
  using (lower(correo) = lower(auth.jwt() ->> 'email'))
  with check (lower(correo) = lower(auth.jwt() ->> 'email'));

-- REXISTRA e IMPARTE: só as filas co meu DNI
create policy "os_meus_rexistros" on rexistra for all to authenticated
  using (dni_profe = public.meu_dni()) with check (dni_profe = public.meu_dni());
create policy "as_miñas_clases_impartidas" on imparte for all to authenticated
  using (dni_profe = public.meu_dni()) with check (dni_profe = public.meu_dni());

-- ALUMNOS: vexo e cambio só os meus; podo dar de alta un alumno novo
create policy "ver_os_meus_alumnos" on alumnos for select to authenticated using (public.e_meu_alumno(dni_expediente));
create policy "cambiar_os_meus_alumnos" on alumnos for update to authenticated using (public.e_meu_alumno(dni_expediente));
create policy "dar_de_alta_alumnos" on alumnos for insert to authenticated with check (true);

-- CLASES DIARIAS: vexo as clases que imparto; podo crear unha nova
create policy "ver_as_miñas_clases" on clases_diarias for select to authenticated
  using (exists (select 1 from imparte i where i.data_hora = clases_diarias.data_hora and i.grupo = clases_diarias.grupo and i.dni_profe = public.meu_dni()));
create policy "cambiar_as_miñas_clases" on clases_diarias for update to authenticated
  using (exists (select 1 from imparte i where i.data_hora = clases_diarias.data_hora and i.grupo = clases_diarias.grupo and i.dni_profe = public.meu_dni()));
create policy "crear_clases" on clases_diarias for insert to authenticated with check (true);

-- ASISTEN A, REALIZAN e AVALÍANSE: só do meu alumnado
create policy "asistencia_do_meu_alumnado" on asisten_a for all to authenticated
  using (public.e_meu_alumno(dni_expediente)) with check (public.e_meu_alumno(dni_expediente));
create policy "marcas_do_meu_alumnado" on realizan for all to authenticated
  using (public.e_meu_alumno(dni_expediente)) with check (public.e_meu_alumno(dni_expediente));
create policy "porcentaxes_do_meu_alumnado" on avalianse for all to authenticated
  using (public.e_meu_alumno(dni_expediente)) with check (public.e_meu_alumno(dni_expediente));

-- O resto (TIPO DE RESULTADO, PROBAS, BAREMO, TRIMESTRE, AVALIACIÓN, CONTÉN, PERTENCEN A)
-- segue compartido polo departamento: calquera profe con sesión pode velo e editalo.
