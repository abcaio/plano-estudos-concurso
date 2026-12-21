# Sincronização entre aparelhos

O site é estático e o progresso atual fica no armazenamento local de cada navegador. Para compartilhar o mesmo progresso em tempo real, configure um projeto Supabase e use a mesma conta de sincronização em todos os aparelhos.

## Configuração

1. Crie um projeto no Supabase.
2. No SQL Editor do projeto, execute o conteúdo de `supabase-sync.sql`.
3. Copie a Project URL e a chave pública `anon`/`publishable` do projeto.
4. Preencha `supabaseUrl` e `supabaseAnonKey` em `sync-config.js`.
5. Publique o site. No aparelho que tem os dados mais atualizados, crie a conta pelo cartão “Sincronização entre aparelhos”. Nos outros aparelhos, entre com a mesma conta.

Não use a chave `service_role` no site. A tabela aplica Row Level Security e cada conta só pode ler e gravar a própria linha.

Na primeira conta, o progresso local do aparelho em que a conta for criada é enviado para a nuvem. Nos acessos seguintes, o progresso da nuvem passa a ser a cópia compartilhada. Alterações feitas no site são enviadas e recebidas pelos outros aparelhos enquanto estiverem conectados.

Documentação: [biblioteca JavaScript](https://supabase.com/docs/reference/javascript/installing), [cadastro por e-mail e senha](https://supabase.com/docs/reference/javascript/auth-signup), [login por e-mail e senha](https://supabase.com/docs/reference/javascript/auth-signinwithpassword) e [mudanças em tempo real](https://supabase.com/docs/guides/realtime/postgres-changes).
