import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';

class HeaderAddAluno extends StatefulWidget {
  const HeaderAddAluno({super.key});

  @override
  State<HeaderAddAluno> createState() => _HeaderAddAlunoState();
}

class _HeaderAddAlunoState extends State<HeaderAddAluno> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 190,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.fromARGB(255, 19, 19, 19), // preto levemente acinzentado
            Color(0xFF2E2E2E), // um cinza um pouco mais claro
          ],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back, color: Colors.green),
              ),

              const SizedBox(width: 30),

              Row(
                children: [
                  Image.asset(
                    'assets/icons/icon_app.png',
                    width: 50,
                    height: 50,
                  ),
                  const SizedBox(width: 10),
                  Text.rich(
                    TextSpan(
                      text: 'Personal',
                      style: TextStyle(
                        fontSize: 26,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                      children: [
                        TextSpan(
                          text: 'GYM',
                          style: TextStyle(
                            color: Color(0xFF00FF57),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 30),

          //Texto alunos
          Text(
            'Seus Alunos',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),

          const SizedBox(height: 15),

          //Linha de status dos alunos
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  border: GradientBoxBorder(
                    gradient: const LinearGradient(
                      colors: [Color.fromARGB(255, 11, 27, 255), Colors.blue],
                    ),
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Ativos'),
              ),

              const SizedBox(width: 20),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  border: GradientBoxBorder(
                    gradient: const LinearGradient(
                      colors: [Color.fromARGB(255, 114, 114, 114), Colors.grey],
                    ),
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Inativos'),
              ),

              const SizedBox(width: 20),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  border: GradientBoxBorder(
                    gradient: const LinearGradient(
                      colors: [
                        Color.fromARGB(255, 255, 25, 8),
                        Color.fromARGB(255, 219, 84, 75),
                      ],
                    ),
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Excluídos'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
