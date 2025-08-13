import 'package:flutter/material.dart';
import 'pessoa_model.dart';

class FormularioCard extends StatefulWidget {
  final Pessoa pessoa;
  final int numero;

  const FormularioCard({super.key, required this.pessoa, required this.numero});

  @override
  State<FormularioCard> createState() => _FormularioCardState();
}

class _FormularioCardState extends State<FormularioCard> {
  final List<String> _opcoesSexo = ['Homem', 'Mulher'];

  Future<void> _selecionarData(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: widget.pessoa.dataNascimento ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      locale: const Locale('pt', 'BR'),
    );
    if (picked != null && picked != widget.pessoa.dataNascimento) {
      setState(() {
        widget.pessoa.dataNascimento = picked;
        widget.pessoa.dataController.text =
            "${picked.day.toString().padLeft(2, '0')}/${picked.month.toString().padLeft(2, '0')}/${picked.year}";
      });
    }
  }

  int _calcularIdade(DateTime dataNascimento) {
    final dataAtual = DateTime.now();
    int idade = dataAtual.year - dataNascimento.year;
    if (dataAtual.month < dataNascimento.month ||
        (dataAtual.month == dataNascimento.month &&
            dataAtual.day < dataNascimento.day)) {
      idade--;
    }
    return idade;
  }

  @override
  Widget build(BuildContext context) {
    // Definimos uma largura para cada card.
    return SizedBox(
      width: 320,
      child: Card(
        margin: const EdgeInsets.only(right: 16.0),
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: widget.pessoa.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Cadastro #${widget.numero}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Divider(height: 24),
                TextFormField(
                  controller: widget.pessoa.nomeController,
                  decoration: const InputDecoration(
                    labelText: 'Nome Completo',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Insira o nome.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: widget.pessoa.dataController,
                  decoration: const InputDecoration(
                    labelText: 'Data de Nascimento',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  readOnly: true,
                  onTap: () => _selecionarData(context),
                  validator: (value) {
                    if (widget.pessoa.dataNascimento == null) {
                      return 'Selecione a data.';
                    }
                    if (_calcularIdade(widget.pessoa.dataNascimento!) < 18) {
                      return 'Deve ter +18 anos.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: widget.pessoa.sexo,
                  decoration: const InputDecoration(
                    labelText: 'Sexo',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.wc),
                  ),
                  items: _opcoesSexo.map((String valor) {
                    return DropdownMenuItem<String>(
                      value: valor,
                      child: Text(valor),
                    );
                  }).toList(),
                  onChanged: (novoValor) {
                    setState(() {
                      widget.pessoa.sexo = novoValor;
                    });
                  },
                  validator: (value) =>
                      value == null ? 'Selecione o sexo.' : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
