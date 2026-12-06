-- =====================================================================
-- Acceso do profesorado
-- Só quen inicia sesión na app (o profe) pode ler e gardar datos.
-- Quen abra a URL sen iniciar sesión non ve nada: son datos de menores.
-- Non cambia ningunha táboa nin columna, só as regras de seguridade (RLS).
-- =====================================================================

do $$
declare
  t text;
begin
  foreach t in array array[
    'tipo_de_resultado', 'probas', 'baremo', 'alumnos', 'profesor',
    'clases_diarias', 'trimestre', 'avaliacion', 'realizan', 'rexistra',
    'imparte', 'asisten_a', 'avalianse', 'pertencen_a', 'conten'
  ]
  loop
    execute format(
      'create policy "profesorado_con_sesion" on public.%I for all to authenticated using (true) with check (true)',
      t
    );
  end loop;
end
$$;
