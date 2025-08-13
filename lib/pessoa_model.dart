import 'package:flutter/material.dart';

// Esta classe vai guardar todos os dados e controladores para um único card.
class Pessoa {
  // Chave única para validar o formulário deste card específico.
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Controladores para os campos de texto.
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController dataController = TextEditingController();

  // Variáveis para guardar os dados.
  DateTime? dataNascimento;
  String? sexo;

  // Construtor da classe.
  Pessoa();
}
