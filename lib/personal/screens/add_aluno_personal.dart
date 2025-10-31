import 'package:flutter/material.dart';
import 'package:personalgym/personal/widgets/addaluno/header_add_aluno.dart';
import 'package:personalgym/personal/widgets/addaluno/search_and_addaluno.dart';

class AddAlunoPersonalScreen extends StatefulWidget {
  const AddAlunoPersonalScreen({super.key});

  @override
  State<AddAlunoPersonalScreen> createState() => _AddAlunoPersonalScreenState();
}

class _AddAlunoPersonalScreenState extends State<AddAlunoPersonalScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            HeaderAddAluno(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(children: [SearchAndAddaluno()]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
