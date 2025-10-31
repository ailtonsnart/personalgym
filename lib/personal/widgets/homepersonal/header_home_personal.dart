import 'package:flutter/material.dart';
import 'package:personalgym/personal/widgets/homepersonal/bottom_sheet_menu_personal.dart';

class HeaderHomePersonal extends StatelessWidget {
  const HeaderHomePersonal({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 290,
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
            Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    //Linha do ícone e nome do app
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

                    const SizedBox(height: 40),

                    CircleAvatar(
                      backgroundColor: const Color.fromARGB(255, 92, 92, 92),
                      radius: 50,
                      child: Icon(Icons.person, size: 70, color: Colors.grey),
                    ),

                    const SizedBox(height: 10),

                    Text('Olá, Ailton', style: TextStyle(color: Colors.white)),
                  ],
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Column(
                      children: [
                        IconButton(
                          onPressed: () =>
                              showCustomBottomSheetPersonal(context),
                          color: Colors.green,
                          icon: Icon(Icons.menu_outlined, size: 30),
                        ),

                        const SizedBox(height: 20),

                        _SocialButton(
                          icon: Icons.notifications_none_outlined,
                          label: 'Notificações',
                          onTap: () {},
                        ),

                        const SizedBox(height: 5),

                        _SocialButton(
                          icon: Icons.comment,
                          label: 'Notificações',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color.fromARGB(255, 61, 61, 61),
            ),
            child: Icon(icon, color: Colors.green, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
