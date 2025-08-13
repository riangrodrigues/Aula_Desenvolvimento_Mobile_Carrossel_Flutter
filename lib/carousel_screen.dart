import 'package:flutter/material.dart';
import 'pessoa_model.dart';
import 'formulario_card.dart'; // Vamos criar este widget no próximo passo.

class CarouselScreen extends StatefulWidget {
  const CarouselScreen({super.key});

  @override
  State<CarouselScreen> createState() => _CarouselScreenState();
}

class _CarouselScreenState extends State<CarouselScreen> {
  // A lista que vai guardar os dados de cada card/formulário.
  final List<Pessoa> _pessoas = [Pessoa()]; // Começamos com um card.

  // Função para adicionar um novo card/formulário à lista.
  void _adicionarPessoa() {
    setState(() {
      _pessoas.add(Pessoa());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Carrossel de Cadastros'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SizedBox(
        height: 400, // Define uma altura para o carrossel.
        child: ListView.builder(
          scrollDirection: Axis.horizontal, // A mágica acontece aqui!
          padding: const EdgeInsets.all(16.0),
          itemCount: _pessoas.length,
          itemBuilder: (context, index) {
            // Para cada item na lista _pessoas, criamos um FormularioCard.
            return FormularioCard(pessoa: _pessoas[index], numero: index + 1);
          },
        ),
      ),
      // Botão flutuante para adicionar novos cards.
      floatingActionButton: FloatingActionButton(
        onPressed: _adicionarPessoa,
        tooltip: 'Adicionar Pessoa',
        child: const Icon(Icons.add),
      ),
    );
  }
}
