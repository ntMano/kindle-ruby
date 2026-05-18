# Testes

A suite automatizada usa RSpec.

## Comando principal

```powershell
bundle exec rspec
```

## Politica

- Cada etapa deve executar os testes correspondentes.
- Falhas bloqueiam o avanco.
- A suite completa deve passar antes da finalizacao do projeto.

## Cobertura implementada

- Model `User`: normalizacao, senha segura e unicidade de e-mail.
- Autenticacao: login, erro de credenciais e logout.
- Painel: bloqueio sem login e acesso autenticado.
- Upload: aceite de PDF/DOCX e rejeicao de outros formatos.
- Conversao: sucesso com mock e erro quando `ebook-convert` nao existe.
- Download: bloqueio sem login, download autenticado e isolamento por usuario.
- Exclusao: bloqueio sem login, exclusao propria e bloqueio de exclusao de outro usuario.
