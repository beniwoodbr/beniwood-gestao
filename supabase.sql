-- Beniwood: estrutura do banco. Cole tudo no Supabase > SQL Editor e clique em Run.
-- Pode rodar de novo sem perder dados.

-- 1) Quem pode usar o sistema (só estes e-mails veem e editam os dados)
create table if not exists public.membros (email text primary key);
alter table public.membros enable row level security;

insert into public.membros (email) values
  ('EMAIL_DA_ALINE'),
  ('EMAIL_DO_IGOR'),
  ('EMAIL_DA_BRENA')
on conflict do nothing;

create or replace function public.eh_membro() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.membros where lower(email) = lower(auth.jwt() ->> 'email'))
$$;

-- 2) Tabelas de dados, com regras de acesso e atualização em tempo real
do $$
declare t text;
begin
  foreach t in array array['projetos','orcamentos','equipe','despesas'] loop
    execute format('create table if not exists public.%I (
      id text primary key,
      dados jsonb not null default ''{}''::jsonb,
      atualizado_em timestamptz not null default now(),
      atualizado_por uuid default auth.uid())', t);
    execute format('alter table public.%I enable row level security', t);
    execute format('drop policy if exists membros_tudo on public.%I', t);
    execute format('create policy membros_tudo on public.%I for all to authenticated using (public.eh_membro()) with check (public.eh_membro())', t);
    begin
      execute format('alter publication supabase_realtime add table public.%I', t);
    exception when duplicate_object then null;
    end;
  end loop;
end $$;

-- 3) Pasta privada para documentos da equipe
insert into storage.buckets (id, name, public) values ('documentos', 'documentos', false)
on conflict (id) do nothing;

drop policy if exists "documentos membros ler" on storage.objects;
drop policy if exists "documentos membros enviar" on storage.objects;
drop policy if exists "documentos membros alterar" on storage.objects;
drop policy if exists "documentos membros apagar" on storage.objects;
create policy "documentos membros ler" on storage.objects for select to authenticated
  using (bucket_id = 'documentos' and public.eh_membro());
create policy "documentos membros enviar" on storage.objects for insert to authenticated
  with check (bucket_id = 'documentos' and public.eh_membro());
create policy "documentos membros alterar" on storage.objects for update to authenticated
  using (bucket_id = 'documentos' and public.eh_membro());
create policy "documentos membros apagar" on storage.objects for delete to authenticated
  using (bucket_id = 'documentos' and public.eh_membro());
