import 'package:flutter/material.dart';

class HeaderTraining extends StatelessWidget {
  const HeaderTraining({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 190,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 33, 34, 34),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //Linha do nome do app e icone de notificações
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back, color: Colors.green),
                ),
                const SizedBox(width: 50),
                Row(
                  children: [
                    Image.asset(
                      'assets/icons/icon_app.png',
                      height: 50,
                      width: 50,
                    ),

                    const SizedBox(width: 10),

                    Text('Personal'),
                    Text(
                      'GYM',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            //Coluna de perfil e nome do usuário
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color.fromARGB(101, 92, 92, 92),
                  radius: 40,
                  child: Icon(
                    Icons.fitness_center,
                    size: 70,
                    color: Colors.green,
                  ),
                ),

                const SizedBox(width: 20),

                Text(
                  'Costas, Bíceps e Abdomen',
                  style: TextStyle(color: Colors.green),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
