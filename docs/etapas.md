# Etapas do Projeto

## Etapa 1 - Bootstrap do projeto Rails

### Objetivo

Criar a base da aplicacao Rails local com SQLite, configurar RSpec e iniciar a documentacao do projeto.

### Conhecimento necessario

- Uso do RubyInstaller com DevKit no Windows.
- Comandos basicos do Rails e Bundler.
- Configuracao de SQLite em ambiente local.
- Estrutura inicial do RSpec em aplicacoes Rails.

### Arquivos criados ou alterados

- Estrutura padrao da aplicacao Rails.
- `Gemfile`
- `.rspec`
- `spec/spec_helper.rb`
- `spec/rails_helper.rb`
- `README.md`
- `docs/etapas.md`
- `docs/regras-do-projeto.md`
- `docs/conhecimento-necessario.md`
- `docs/comandos.md`
- `docs/testes.md`

### Implementacao

A aplicacao Rails foi criada no diretorio do projeto usando SQLite. O RSpec foi configurado como suite de testes automatizados. Dependencias nao solicitadas para o v1 foram removidas do `Gemfile`.

### Testes

Comando executado:

```powershell
bundle exec rspec
```

Resultado: `0 examples, 0 failures`.

Status: concluida.

## Etapa 2 - Autenticacao simples

### Objetivo

Criar autenticacao local com e-mail e senha, sem provedores externos, e preparar a protecao das rotas internas.

### Conhecimento necessario

- Model `User` com `has_secure_password`.
- Gem `bcrypt` para senha segura.
- Sessions controller com criacao e destruicao de sessao.
- Filtros de controller para exigir usuario logado.

### Arquivos criados ou alterados

- `app/models/user.rb`
- `db/migrate/20260517215334_create_users.rb`
- `app/controllers/application_controller.rb`
- `app/controllers/sessions_controller.rb`
- `app/controllers/conversions_controller.rb`
- `app/views/sessions/new.html.erb`
- `app/views/conversions/show.html.erb`
- `config/routes.rb`
- `spec/models/user_spec.rb`
- `spec/requests/sessions_spec.rb`

### Implementacao

Foi criado login simples com e-mail e senha usando `has_secure_password`. A sessao armazena apenas `user_id`, e rotas internas podem usar `before_action :require_login`.

### Testes

Comando executado:

```powershell
bundle exec rspec spec\models\user_spec.rb spec\requests\sessions_spec.rb
```

Resultado: `5 examples, 0 failures`.

Status: concluida.

## Etapa 3 - Painel de conversao

### Objetivo

Criar painel acessivel apenas para usuario logado e exibir formulario de upload para conversao.

### Conhecimento necessario

- Rotas protegidas com `before_action`.
- Views ERB com `form_with`.
- Specs de request para acesso autenticado e nao autenticado.

### Arquivos criados ou alterados

- `app/controllers/conversions_controller.rb`
- `app/views/conversions/show.html.erb`
- `config/routes.rb`
- `spec/requests/conversions_spec.rb`

### Implementacao

O painel protegido foi criado com formulario de upload multipart. Usuarios nao logados sao redirecionados para o login.

### Testes

Comando executado:

```powershell
bundle exec rspec spec\requests\conversions_spec.rb
```

Resultado: `3 examples, 0 failures`.

Status: concluida.

## Etapa 4 - Upload de arquivos

### Objetivo

Configurar Active Storage, aceitar apenas `.pdf` e `.docx`, rejeitar outros formatos e testar as validacoes.

### Conhecimento necessario

- Active Storage com armazenamento local.
- Anexos em models Rails.
- Validacao de content type e extensao.
- Uploads em specs de request e model.

### Arquivos criados ou alterados

- Migrations do Active Storage.
- `db/migrate/20260517215559_create_conversions.rb`
- `app/models/conversion.rb`
- `app/models/user.rb`
- `app/controllers/conversions_controller.rb`
- `app/views/conversions/index.html.erb`
- `spec/models/conversion_spec.rb`
- `spec/requests/conversions_spec.rb`
- Fixtures em `spec/fixtures/files/`.

### Implementacao

Foi configurado Active Storage local. O model `Conversion` possui anexo de entrada e valida somente PDF e DOCX por content type e extensao.

### Testes

Comando executado:

```powershell
bundle exec rspec spec\models\conversion_spec.rb spec\requests\conversions_spec.rb
```

Resultado: `8 examples, 0 failures`.

Status: concluida.

## Etapa 5 - Conversao para EPUB

### Objetivo

Integrar com `ebook-convert`, criar servico de conversao para EPUB, tratar ausencia do Calibre e testar com mocks.

### Conhecimento necessario

- Execucao de comandos externos com Ruby.
- Active Storage para anexar arquivo convertido.
- Tratamento de excecoes de binario ausente.
- Mocks em RSpec para isolar dependencia externa.

### Arquivos criados ou alterados

- `app/services/epub_conversion_service.rb`
- `app/controllers/conversions_controller.rb`
- `spec/services/epub_conversion_service_spec.rb`
- `spec/requests/conversions_spec.rb`

### Implementacao

Foi criado `EpubConversionService`, que chama `ebook-convert`, anexa o `.epub` gerado e marca a conversao como `converted`. Quando o binario nao existe, a conversao fica como `failed` e o erro e tratado.

### Testes

Comando executado:

```powershell
bundle exec rspec spec\services\epub_conversion_service_spec.rb spec\requests\conversions_spec.rb
```

Resultado: `8 examples, 0 failures`.

Status: concluida.

## Etapa 6 - Download do arquivo convertido

### Objetivo

Permitir download do `.epub` gerado, bloqueando acesso de usuarios nao logados.

### Conhecimento necessario

- Rotas member em Rails.
- Active Storage download.
- `send_data` em controllers.
- Specs de request para autenticacao e resposta de arquivo.

### Arquivos criados ou alterados

- `config/routes.rb`
- `app/controllers/conversions_controller.rb`
- `app/views/conversions/index.html.erb`
- `spec/requests/downloads_spec.rb`

### Implementacao

Foi criada rota de download do EPUB convertido. O controller busca a conversao apenas dentro de `current_user.conversions`, bloqueando acesso anonimo e evitando download de arquivo de outro usuario.

### Testes

Comando executado:

```powershell
bundle exec rspec spec\requests\downloads_spec.rb spec\requests\conversions_spec.rb
```

Resultado: `9 examples, 0 failures`.

Status: concluida.

## Etapa 7 - Documentacao final e testes completos

### Objetivo

Atualizar toda a documentacao obrigatoria, rodar a suite completa de testes e validar inicializacao local da aplicacao.

### Conhecimento necessario

- Documentacao operacional de Rails local.
- Execucao completa de RSpec.
- Validacao de boot da aplicacao Rails.

### Arquivos criados ou alterados

- `README.md`
- `docs/etapas.md`
- `docs/regras-do-projeto.md`
- `docs/conhecimento-necessario.md`
- `docs/comandos.md`
- `docs/testes.md`
- `db/seeds.rb`

### Implementacao

Documentacao final revisada. Foi adicionado seed local para permitir login manual sem cadastro publico.

### Testes

Comandos executados:

```powershell
bundle exec rails db:prepare
bundle exec rails db:seed
bundle exec rspec
```

Resultado: `19 examples, 0 failures`.

Validacao local:

```powershell
bundle exec rails server -p 3000 -b 127.0.0.1
```

`GET /up` respondeu com HTTP `200`.

Status: concluida.

## Ajuste posterior - Exclusao de conversoes

### Objetivo

Permitir que o usuario apague tentativas de conversao exibidas no painel.

### Conhecimento necessario

- Rota `destroy` em resource Rails.
- `button_to` com metodo `delete`.
- Restricao por `current_user.conversions`.

### Arquivos criados ou alterados

- `config/routes.rb`
- `app/controllers/conversions_controller.rb`
- `app/views/conversions/index.html.erb`
- `spec/requests/conversions_spec.rb`
- `README.md`
- `docs/testes.md`

### Implementacao

Foi adicionado botao `Apagar` para cada conversao. A exclusao busca o registro apenas dentro das conversoes do usuario logado.

### Testes

Comandos executados:

```powershell
bundle exec rspec spec\requests\conversions_spec.rb
bundle exec rspec
```

Resultados:

- `9 examples, 0 failures`
- `22 examples, 0 failures`

Status: concluida.
