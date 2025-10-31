import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:personalgym/aluno/screens/training_screen.dart';

class TreinoCard extends StatefulWidget {
  const TreinoCard({super.key});

  @override
  State<TreinoCard> createState() => _TreinoCardState();
}

class _TreinoCardState extends State<TreinoCard> {
  bool expandido = false;

  // Exemplo de dias concluídos
  final List<bool> diasConcluidos = [
    true,
    false,
    true,
    false,
    true,
    false,
    false,
  ];
  final List<String> dias = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // --- CARD "Treino de Hoje" ---
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => TrainingScreen()),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 25),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color.fromARGB(
                    255,
                    19,
                    19,
                    19,
                  ), // preto levemente acinzentado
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
                Icon(Icons.fitness_center, color: Colors.green, size: 40),
                const SizedBox(width: 16),

                // Texto do treino
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Treino de hoje!",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Costas, Bíceps e Abdomen",
                        style: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ],
                  ),
                ),

                // Seta para expandir
                Icon(Icons.chevron_right, color: Colors.grey, size: 28),
              ],
            ),
          ),
        ),

        GestureDetector(
          onTap: () => setState(() => expandido = !expandido),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            margin: const EdgeInsets.only(top: 10, bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E1E1E),
              borderRadius: BorderRadius.circular(16),
            ),

            child: Column(
              children: [
                // Cabeçalho
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Treinos da semana",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Icon(
                      expandido ? Icons.expand_less : Icons.expand_more,
                      color: Colors.white,
                    ),
                  ],
                ),

                // Conteúdo expansível
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Ainda não há treinos!!!',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  crossFadeState: expandido
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 300),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
