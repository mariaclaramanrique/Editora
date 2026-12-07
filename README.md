# Editora — Gerenciamento de Revistas

Projeto desenvolvido em Flutter para a disciplina de Tecnologia de Construção de Software I — PUC Goiás.

## Objetivo

Desenvolver um aplicativo para gerenciamento de revistas utilizando uma API REST, permitindo realizar as quatro operações CRUD.

## Funcionalidades

- Listagem de revistas (GET).
- Cadastro de revistas (POST).
- Edição de revistas (PUT).
- Exclusão de revistas com confirmação (DELETE).
- Validação dos campos obrigatórios.
- Atualização automática da listagem após cada operação.
- Tratamento de erros de comunicação com a API.

## Tecnologias utilizadas

- Flutter
- Dart
- Biblioteca HTTP
- API REST
- JSON

## Campos do registro

- id: identificador gerado pela API.
- titulo: String.
- edicao: String.
- paginas: int.

## Configuração da API

O aplicativo utiliza automaticamente os seguintes endereços:

- Emulador Android: http://10.0.2.2:3000/revistas
- Simulador iOS e Chrome: http://localhost:3000/revistas

## Endpoints

| Método | Rota | Operação |
|---|---|---|
| GET | /revistas | Listar |
| POST | /revistas | Cadastrar |
| PUT | /revistas/:id | Editar |
| DELETE | /revistas/:id | Excluir |

## Instruções de execução

1. Possuir o Flutter SDK instalado.
2. Clonar o repositório.
3. Abrir o terminal na pasta do projeto.
4. Executar `flutter pub get`.
5. Iniciar a API REST disponibilizada pelo professor.
6. Executar `flutter run` para utilizar o emulador ou `flutter run -d chrome` para utilizar o navegador.

Caso seja necessário utilizar outro endereço de API, executar:

`flutter run --dart-define=API_URL=http://IP_DO_SERVIDOR:3000/revistas`

Para execução pelo Chrome, a API deverá permitir requisições CORS.

## Observações

A aplicação foi desenvolvida conforme o contrato REST fornecido no enunciado da avaliação. A compilação, a interface, a validação do formulário e o tratamento de falhas de conexão foram testados.

Os testes completos das operações CRUD dependem da disponibilidade da API fornecida pelo professor. Não foi implementado servidor ou banco de dados próprio.