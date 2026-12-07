import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const WebServiceDemoApp());
}

class WebServiceDemoApp extends StatelessWidget {
  const WebServiceDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demonstração HTTP',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const TodoPage(),
    );
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  bool _isLoading = false;
  String? _errorMessage;
  Map<String, dynamic>? _todo;

  Future<void> _loadTodo() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final uri = Uri.parse(
        'https://jsonplaceholder.typicode.com/todos/1',
      );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;

        if (!mounted) return;
        setState(() {
          _todo = decoded;
        });
      } else {
        throw Exception(
          'O servidor respondeu com o código ${response.statusCode}.',
        );
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorMessage = 'Não foi possível obter os dados: $error';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dados de um serviço remoto'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Vamos obter uma tarefa através de um pedido HTTP GET.',
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _isLoading ? null : _loadTodo,
              child: const Text('Obter tarefa'),
            ),
            const SizedBox(height: 20),
            if (_isLoading)
              const Center(child: CircularProgressIndicator()),
            if (_errorMessage != null)
              Text(
                _errorMessage!,
                style: const TextStyle(color: Colors.red),
              ),
            if (_todo != null) ...[
              Text('ID: ${_todo!['id']}'),
              Text('Título: ${_todo!['title']}'),
              Text('Concluída: ${_todo!['completed']}'),
            ],
          ],
        ),
      ),
    );
  }
}
