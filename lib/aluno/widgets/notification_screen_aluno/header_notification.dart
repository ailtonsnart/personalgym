import 'package:flutter/material.dart';

class HeaderNotification extends StatelessWidget {
  const HeaderNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 80,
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
            Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back, color: Colors.green),
                ),

                const SizedBox(width: 20),

                Text('Notificações'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
