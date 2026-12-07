EXEMPLO DA AULA 8 — HTTP / REST / JSON

1. Abra um projeto Flutter (idealmente uma cópia de trabalho).
2. No terminal, dentro da pasta do projeto, execute:
      flutter pub add http
3. Substitua lib/main.dart pelo conteúdo de main_aula8_webservice.dart.
4. Execute:
      flutter run

O exemplo faz um pedido GET a:
https://jsonplaceholder.typicode.com/todos/1

É um serviço público de testes e requer ligação à Internet. Teste o endpoint e a rede
antes da aula. Se estiver indisponível, use esta resposta JSON para explicar a estrutura:

{
  "userId": 1,
  "id": 1,
  "title": "delectus aut autem",
  "completed": false
}

O exemplo mantém o import material_ui usado no projeto do docente:
  import 'package:material_ui/material_ui.dart';

O foco é GET → resposta HTTP → verificação do status → descodificação JSON →
apresentação dos dados. Não inclui autenticação, Supabase nem escrita na base de dados.

Nota: para uma aplicação real, apresentar mensagens de erro amigáveis ao utilizador
e registar os detalhes técnicos separadamente.
