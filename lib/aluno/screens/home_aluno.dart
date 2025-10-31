import 'package:flutter/material.dart';
import 'package:personalgym/aluno/widgets/homealuno/header.dart';
import 'package:personalgym/aluno/widgets/homealuno/redes_sociais.dart';
import 'package:personalgym/aluno/widgets/homealuno/section_options.dart';
import 'package:personalgym/aluno/widgets/homealuno/training_daily.dart';
import 'package:personalgym/aluno/widgets/homealuno/trainings.dart';

class HomeAluno extends StatefulWidget {
  const HomeAluno({super.key});

  @override
  State<HomeAluno> createState() => _HomeAlunoState();
}

class _HomeAlunoState extends State<HomeAluno> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 17, 17, 17),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            HeaderAluno(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      TreinoCard(),
                      TreinosSemanaCard(),
                      SectionOptions(),
                      RedesSociaisCard(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
