# Kindle Converter

Aplicacao local em Ruby on Rails para receber arquivos `.pdf` e `.docx`, converter para `.epub` com Calibre/`ebook-convert` e permitir download do arquivo convertido.

## Stack

- Ruby on Rails
- SQLite local
- RSpec
- Active Storage
- Calibre/`ebook-convert`
- Views ERB padrao do Rails

## Status

V1 implementado localmente com login simples, painel protegido, upload validado, conversao para EPUB e download do arquivo convertido.
O painel tambem permite apagar tentativas de conversao do proprio usuario.

## Requisitos locais

- Ruby 3.3 ou superior.
- SQLite.
- Calibre instalado com o comando `ebook-convert` disponivel no PATH.

## Preparacao

```powershell
bundle install
bundle exec rails db:prepare
bundle exec rails db:seed
```

Usuario local criado pelo seed:

- E-mail: `usuario@example.com`
- Senha: `senha123`

## Executar

```powershell
bundle exec rails server
```

Acesse `http://localhost:3000`.

## Testes

```powershell
bundle exec rspec
```

## Documentacao

- `docs/etapas.md`
- `docs/regras-do-projeto.md`
- `docs/conhecimento-necessario.md`
- `docs/comandos.md`
- `docs/testes.md`
