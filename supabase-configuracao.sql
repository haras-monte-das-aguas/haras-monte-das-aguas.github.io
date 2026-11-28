-- Haras Monte das Águas: banco de dados no Supabase
-- Cole tudo isto no SQL Editor do Supabase e clique em "Run" (uma vez só).

create table if not exists public.haras_registros (
  colecao        text        not null,           -- animais, pessoas, eventos, comunicacoes...
  id             text        not null,           -- ANI-0001, PES-0001...
  dados          jsonb       not null default '{}'::jsonb,
  atualizado_em  timestamptz not null default now(),
  atualizado_por text,
  primary key (colecao, id)
);

-- Segurança: só quem fez login consegue ler ou alterar.
alter table public.haras_registros enable row level security;

-- Permite que usuários logados usem a tabela pelo sistema (as regras abaixo continuam valendo).
grant select, insert, update, delete on public.haras_registros to authenticated;
revoke all on public.haras_registros from anon;

create policy "logados podem ler"     on public.haras_registros for select to authenticated using (true);
create policy "logados podem incluir" on public.haras_registros for insert to authenticated with check (true);
create policy "logados podem alterar" on public.haras_registros for update to authenticated using (true) with check (true);
create policy "logados podem excluir" on public.haras_registros for delete to authenticated using (true);

-- Atualização ao vivo: quando uma pessoa salva, a tela das outras se atualiza.
alter publication supabase_realtime add table public.haras_registros;

-- Documentos dos animais (PDFs, fotos etc.), guardados no Storage do Supabase.
insert into storage.buckets (id, name, public) values ('documentos', 'documentos', false)
on conflict (id) do nothing;

create policy "logados leem documentos"     on storage.objects for select to authenticated using (bucket_id = 'documentos');
create policy "logados enviam documentos"   on storage.objects for insert to authenticated with check (bucket_id = 'documentos');
create policy "logados alteram documentos"  on storage.objects for update to authenticated using (bucket_id = 'documentos');
create policy "logados excluem documentos"  on storage.objects for delete to authenticated using (bucket_id = 'documentos');
