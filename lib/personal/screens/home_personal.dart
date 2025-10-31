import 'package:flutter/material.dart';
import 'package:personalgym/personal/widgets/homepersonal/alunos_gerency.dart';
import 'package:personalgym/personal/widgets/homepersonal/header_home_personal.dart';
import 'package:personalgym/personal/widgets/homepersonal/section_options_personal.dart';

class HomePersonal extends StatefulWidget {
  const HomePersonal({super.key});

  @override
  State<HomePersonal> createState() => _HomePersonalState();
}

class _HomePersonalState extends State<HomePersonal> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 17, 17, 17),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            HeaderHomePersonal(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      AlunosGerency(),
                      const SizedBox(height: 20),
                      SectionOptionsPersonal(),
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
