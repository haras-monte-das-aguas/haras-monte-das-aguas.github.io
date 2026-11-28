# Haras Monte das Águas · Sistema de Gestão

Sistema que substitui a planilha *Haras_Monte_das_Águas 1.1*. Funciona no navegador do computador e do celular.

## O que vai em cada arquivo

| Arquivo | Para que serve | Vai para o GitHub? |
|---|---|---|
| `index.html` | O sistema inteiro | Sim |
| `config.js` | Endereço e chave do Supabase | Sim |
| `LEIAME.md` | Este guia | Sim |
| `supabase-configuracao.sql` | Cria o banco de dados | Sim |
| `dados-iniciais-haras.json` | Os dados da planilha (animais, pessoas, registros, mortes) | **Não.** Tem nomes, telefones e e-mails. Guarde no seu computador. |

## Como as peças se encaixam

- **GitHub Pages** hospeda o sistema (o `index.html`) e dá um endereço na internet.
- **Supabase** guarda os dados e os documentos dos animais, e controla quem entra (login com e-mail e senha). É ele que permite várias pessoas usarem ao mesmo tempo.

Os dois têm plano gratuito.

## Passo 1 · Supabase (banco de dados e login)

1. Crie uma conta em supabase.com e clique em **New project**. Nome: `haras-monte-das-aguas`. Região: **South America (São Paulo)**. Anote a senha do banco num lugar seguro.
2. No menu da esquerda, abra **SQL Editor**, cole todo o conteúdo de `supabase-configuracao.sql` e clique em **Run**.
3. Em **Authentication → Sign In / Providers**, desligue **Allow new users to sign up**. Assim só entra quem você cadastrar.
4. Em **Authentication → Users → Add user → Create new user**, cadastre cada pessoa com e-mail e senha e marque **Auto Confirm User**.
5. Em **Project Settings → API**, copie a **Project URL** e a chave **anon public**.

## Passo 2 · Colocar a URL e a chave no sistema

Abra o arquivo `config.js` num editor de texto e cole a URL e a chave entre as aspas:

```js
window.HARAS_CONFIG = {
  supabaseUrl: "https://xxxx.supabase.co",
  supabaseAnonKey: "eyJ..."
};
```

A chave *anon public* pode ficar no GitHub: ela sozinha não abre os dados, só o login abre.

## Passo 3 · GitHub (hospedagem)

1. Crie uma conta em github.com.
2. Clique em **New repository**. Nome: `haras-monte-das-aguas`. Deixe **Public** (o plano gratuito só publica sites de repositórios públicos; os dados não ficam lá, ficam no Supabase).
3. Clique em **uploading an existing file**, arraste `index.html`, `config.js`, `LEIAME.md` e `supabase-configuracao.sql`, e clique em **Commit changes**.
4. Vá em **Settings → Pages**. Em **Branch**, escolha `main` e `/ (root)` e clique em **Save**.
5. Em um ou dois minutos aparece o endereço, algo como `https://seu-usuario.github.io/haras-monte-das-aguas/`.

## Passo 4 · Primeiro acesso e dados da planilha

1. No Supabase, em **Authentication → URL Configuration**, cole o endereço do site em **Site URL** (sem isso, o link de “Esqueci a senha” chega quebrado).
2. Abra o endereço e entre com o seu e-mail e senha.
3. Vá em **Configurações → Restaurar de arquivo** e escolha `dados-iniciais-haras.json` (ou o backup que você baixou do artefato, se lançou dados lá).
4. Pronto: os dados da planilha estão no banco e todos os usuários veem a mesma coisa.

## Para mudar algo depois

- **Mudança no sistema** (telas, regras, campos): peça ao Claude, que devolve um `index.html` novo. No GitHub, clique em **Add file → Upload files**, arraste o arquivo novo (mesmo nome) e clique em **Commit changes**. Ele substitui o antigo.
- **Nunca suba um `config.js` em branco por cima do seu**: é ele que guarda a ligação com o Supabase.
- Os dados e documentos não são afetados, porque ficam no Supabase. O site se atualiza em um ou dois minutos (se não aparecer, recarregue a página).

## Cópia de segurança

Em **Configurações → Baixar backup** sai um arquivo `.json` com todos os cadastros. Vale fazer uma vez por mês.

Os documentos anexados aos animais (PDFs, fotos) não entram nesse arquivo: eles ficam guardados no Supabase, em **Storage → documentos**. O plano gratuito tem 1 GB de espaço.
