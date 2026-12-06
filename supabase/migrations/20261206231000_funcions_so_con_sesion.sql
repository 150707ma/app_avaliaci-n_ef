-- As dúas funcións auxiliares das regras de acceso só as pode usar quen ten sesión iniciada
revoke execute on function public.meu_dni() from public, anon;
revoke execute on function public.e_meu_alumno(text) from public, anon;
grant execute on function public.meu_dni() to authenticated;
grant execute on function public.e_meu_alumno(text) to authenticated;
