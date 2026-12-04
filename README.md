# Sistema Beniwood

No ar em: https://beniwood-gestao.vercel.app/

## Como foi colocado no ar

O sistema tem duas partes:
- **Supabase** guarda os dados (projetos, orçamentos, equipe, despesas) e os documentos da equipe, e cuida do login dos sócios.
- **Vercel** hospeda as telas (este site).

## 1. Supabase (banco de dados)
1. Crie uma conta em https://supabase.com e clique em **New project**. Nome: `beniwood`. Região: **South America (São Paulo)**. Guarde a senha do banco num lugar seguro.
2. Abra **SQL Editor**, cole o conteúdo do arquivo `supabase.sql`, troque `EMAIL_DA_ALINE`, `EMAIL_DO_IGOR` e `EMAIL_DA_BRENA` pelos e-mails reais e clique em **Run**.
3. Em **Authentication > Users > Add user > Create new user**, crie um usuário para cada sócio (mesmo e-mail do passo 2), com senha. Marque **Auto Confirm User**.
4. Em **Authentication > Sign In / Providers**, desligue **Allow new users to sign up**. Assim ninguém de fora cria conta.
5. Em **Project Settings > API Keys** copie a chave **publishable** (ou a "anon public"), e em **Project Settings > Data API** copie a **Project URL**. Cole as duas no arquivo `config.js`.

## 2. Vercel (site)
1. Crie uma conta em https://vercel.com (pode entrar com o GitHub).
2. **Add New > Project**, escolha o repositório `beniwood-gestao` e clique em **Deploy**. Não precisa mudar nenhuma configuração.
3. O site fica num endereço como `beniwood-gestao.vercel.app`. Dá para usar um domínio próprio em **Settings > Domains**.

## 3. Cuidados
- No plano gratuito do Supabase, o projeto **pausa se ficar 7 dias sem uso**. Os dados não se perdem: é só entrar no painel do Supabase e clicar em **Restore**.
- O plano gratuito **não guarda cópias automáticas**. Use o botão **Backup**, no topo do sistema, toda semana e guarde o arquivo (Drive, por exemplo). O botão **Importar** restaura um backup.
- Para cópias diárias automáticas, o plano Pro do Supabase custa US$ 25 por mês.
