import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'cadastro_revista_page.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: EditoraPage(),
  ));
}

class EditoraPage extends StatefulWidget {
  const EditoraPage({super.key});

  @override
  State<EditoraPage> createState() => _EditoraPageState();
}

class _EditoraPageState extends State<EditoraPage> {
  List<dynamic> revistas = [];

  // Configuração da URL da API
  final String url = const String.fromEnvironment(
    'API_URL',
    defaultValue: '',
  ).isNotEmpty
      ? const String.fromEnvironment('API_URL')
      : !kIsWeb && defaultTargetPlatform == TargetPlatform.android
      ? 'http://10.0.2.2:3000/revistas'
      : 'http://localhost:3000/revistas';

  @override
  void initState() {
    super.initState();
    listar();
  }

  void mostrarErro(String mensagem) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensagem)),
    );
  }

  // GET - Listar revistas
  Future<void> listar() async {
    try {
      final resposta = await http.get(Uri.parse(url));

      if (resposta.statusCode == 200) {
        if (!mounted) return;

        setState(() {
          revistas = jsonDecode(resposta.body);
        });
      } else {
        mostrarErro('Erro ao listar revistas');
      }
    } catch (e) {
      mostrarErro('Erro de conexão com a API');
    }
  }

  // POST - Cadastrar revista
  Future<void> cadastrar() async {
    final resultado = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => const CadastroRevistaPage(),
      ),
    );

    if (resultado == null) return;

    try {
      final resposta = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(resultado),
      );

      if (resposta.statusCode == 201 ||
          resposta.statusCode == 200) {
        await listar();
      } else {
        mostrarErro('Erro ao cadastrar revista');
      }
    } catch (e) {
      mostrarErro('Erro de conexão com a API');
    }
  }

  // PUT - Editar revista
  Future<void> editar(int index) async {
    final revista = revistas[index];
    final id = revista['id'];

    final resultado = await Navigator.push<Map<String, dynamic>>(
      context,
      MaterialPageRoute(
        builder: (context) => CadastroRevistaPage(
          revista: revista,
        ),
      ),
    );

    if (resultado == null) return;

    try {
      final resposta = await http.put(
        Uri.parse('$url/$id'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(resultado),
      );

      if (resposta.statusCode == 200 ||
          resposta.statusCode == 204) {
        await listar();
      } else {
        mostrarErro('Erro ao editar revista');
      }
    } catch (e) {
      mostrarErro('Erro de conexão com a API');
    }
  }

  // DELETE - Excluir revista
  Future<void> excluir(int index) async {
    final id = revistas[index]['id'];

    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Excluir revista'),
        content: const Text(
          'Deseja realmente excluir esta revista?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Excluir'),
          ),
        ],
      ),
    );

    if (confirmar != true) return;

    try {
      final resposta = await http.delete(
        Uri.parse('$url/$id'),
      );

      if (resposta.statusCode == 200 ||
          resposta.statusCode == 204) {
        await listar();
      } else {
        mostrarErro('Erro ao excluir revista');
      }
    } catch (e) {
      mostrarErro('Erro de conexão com a API');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Editora - Revistas'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: listar,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: revistas.isEmpty
          ? const Center(
        child: Text('Nenhuma revista cadastrada'),
      )
          : ListView.builder(
        itemCount: revistas.length,
        itemBuilder: (context, index) {
          final revista = revistas[index];

          return ListTile(
            leading: const Icon(
              Icons.menu_book,
              color: Colors.blue,
            ),
            title: Text(revista['titulo'].toString()),
            subtitle: Text(
              'Edição: ${revista['edicao']}\n'
                  'Páginas: ${revista['paginas']}',
            ),
            onTap: () => editar(index),
            trailing: IconButton(
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
              onPressed: () => excluir(index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        onPressed: cadastrar,
        child: const Icon(Icons.add),
      ),
    );
  }
}