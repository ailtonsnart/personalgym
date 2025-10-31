import 'package:flutter/material.dart';
import 'package:personalgym/aluno/screens/notification_aluno.dart';
import 'package:personalgym/aluno/widgets/homealuno/bottom_sheet_menu.dart';

class HeaderAluno extends StatelessWidget {
  const HeaderAluno({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 270,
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            //Linha do nome do app e icone de notificações
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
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

                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => NotificationAluno(),
                          ),
                        );
                      },
                      color: Colors.green,
                      icon: Icon(Icons.notifications_none_outlined, size: 30),
                    ),

                    IconButton(
                      onPressed: () => showCustomBottomSheet(context),
                      color: Colors.green,
                      icon: Icon(Icons.menu_outlined, size: 30),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            //Coluna de perfil e nome do usuário
            Column(
              children: [
                CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 92, 92, 92),
                  radius: 50,
                  child: Icon(Icons.person, size: 70, color: Colors.grey),
                ),

                Text('Ailton Snart', style: TextStyle(color: Colors.green)),
              ],
            ),

            const SizedBox(height: 20),

            //Linha do Olá
            Row(children: [Text('Olá, Ailton!')]),
          ],
        ),
      ),
    );
  }
}
