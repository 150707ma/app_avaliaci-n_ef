-- =====================================================================
-- UNIDADES DIDÁCTICAS — parte 2 (despois de encher os datos con supabase/datos_unidades_didacticas.sql)
-- =====================================================================

-- Toda sesión pertence a unha UD
alter table clases_diarias
  alter column curso_academico set not null,
  alter column curso set not null,
  alter column numero_ud set not null,
  add foreign key (curso_academico, curso, codigo_centro, numero_ud) references unidade_didactica;

-- PERTENCEN A: agora PROBAS n:m UNIDADE DIDÁCTICA (o trimestre xa o indica a UD)
alter table pertencen_a drop constraint pertencen_a_curso_academico_curso_codigo_centro_fkey;
alter table pertencen_a alter column numero_ud set not null;
alter table pertencen_a add primary key (nome_proba, curso_academico, curso, codigo_centro, numero_ud);
alter table pertencen_a add foreign key (curso_academico, curso, codigo_centro, numero_ud) references unidade_didactica on delete cascade;

-- AVALÍANSE pasa a ser ADAPTACIÓN (as porcentaxes xerais están agora nos pesos dos criterios de cada UD)
drop table avalianse;
