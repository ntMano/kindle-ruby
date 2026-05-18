# Conhecimento Necessario

## Rails

Conhecer estrutura MVC, rotas, controllers, models, views ERB, migrations e helpers de formulario.

## Autenticacao

Usar `has_secure_password` com `bcrypt`, armazenando senha como `password_digest` e controlando sessao por cookie local.

## Active Storage

Anexar arquivos enviados pelo usuario, validar tipo permitido e persistir os blobs em disco no ambiente local.

## Conversao

Integrar com o binario `ebook-convert`, instalado pelo Calibre, gerando arquivos `.epub`.

O comando e executado pelo servico `EpubConversionService`. Em testes, a chamada externa e mockada para nao depender do Calibre instalado.

## Testes

Usar RSpec para cobrir models, requests, servicos e fluxos principais.

As specs de request validam autenticacao, painel, upload e download. As specs de servico validam a integracao isolada com o conversor.
