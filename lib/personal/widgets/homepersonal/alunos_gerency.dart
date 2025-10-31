import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:personalgym/personal/screens/add_aluno_personal.dart';

class AlunosGerency extends StatefulWidget {
  const AlunosGerency({super.key});

  @override
  State<AlunosGerency> createState() => _AlunosGerencyState();
}

class _AlunosGerencyState extends State<AlunosGerency> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => AddAlunoPersonalScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(255, 19, 19, 19), // preto levemente acinzentado
              Color(0xFF2E2E2E), // um cinza um pouco mais claro
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: GradientBoxBorder(
            width: 1.8,
            gradient: const LinearGradient(
              colors: [Colors.green, Color.fromARGB(255, 89, 255, 111)],
            ),
          ),
        ),
        child: Row(
          children: [
            // Ícone do treino
            Image.asset('assets/icons/groups.png'),
            const SizedBox(width: 16),

            // Texto do treino
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Alunos",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "7 Alunos",
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),

            // Seta para expandir
            Icon(Icons.chevron_right, size: 28),
          ],
        ),
      ),
    );
  }
}
