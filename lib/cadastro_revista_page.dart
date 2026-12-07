import 'package:flutter/material.dart';

class CadastroRevistaPage extends StatefulWidget {
  final Map<String, dynamic>? revista;

  const CadastroRevistaPage({super.key, this.revista});

  @override
  State<CadastroRevistaPage> createState() =>
      _CadastroRevistaPageState();
}

class _CadastroRevistaPageState
    extends State<CadastroRevistaPage> {
  final formKey = GlobalKey<FormState>();

  final tituloController = TextEditingController();
  final edicaoController = TextEditingController();
  final paginasController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.revista != null) {
      tituloController.text =
          widget.revista!['titulo'].toString();

      edicaoController.text =
          widget.revista!['edicao'].toString();

      paginasController.text =
          widget.revista!['paginas'].toString();
    }
  }

  void salvar() {
    if (formKey.currentState!.validate()) {
      Navigator.pop(context, <String, dynamic>{
        'titulo': tituloController.text.trim(),
        'edicao': edicaoController.text.trim(),
        'paginas': int.parse(
          paginasController.text.trim(),
        ),
      });
    }
  }

  String? validar(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatório';
    }
    return null;
  }

  String? validarPaginas(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatório';
    }

    final numero = int.tryParse(valor.trim());

    if (numero == null || numero <= 0) {
      return 'Informe um número inteiro positivo';
    }

    return null;
  }

  @override
  void dispose() {
    tituloController.dispose();
    edicaoController.dispose();
    paginasController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.revista == null
              ? 'Cadastrar Revista'
              : 'Editar Revista',
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: tituloController,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder(),
                ),
                validator: validar,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: edicaoController,
                decoration: const InputDecoration(
                  labelText: 'Edição',
                  border: OutlineInputBorder(),
                ),
                validator: validar,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: paginasController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Páginas',
                  border: OutlineInputBorder(),
                ),
                validator: validarPaginas,
              ),
              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: salvar,
                child: const Text('Salvar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}