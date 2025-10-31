import 'package:flutter/material.dart';

void showCustomBottomSheetPersonal(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: const Color.fromARGB(244, 19, 19, 19), // fundo escuro
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color.fromARGB(169, 19, 19, 19), // preto levemente acinzentado
              Color.fromARGB(139, 46, 46, 46), // um cinza um pouco mais claro
            ],
          ),
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 25),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Logo e nome do app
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

              const SizedBox(height: 20),

              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: const Color.fromARGB(255, 92, 92, 92),
                    radius: 60,
                    child: Icon(Icons.person, size: 70, color: Colors.grey),
                  ),

                  const SizedBox(width: 20),

                  Text('Olá, Ailton', style: TextStyle(color: Colors.white)),
                ],
              ),

              const SizedBox(height: 20),

              Container(
                height: 1,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),

              const SizedBox(height: 20),

              // Opções
              Row(
                children: [
                  Image.asset('assets/icons/edit_profile.png'),
                  const SizedBox(width: 10),
                  Text(
                    'Editar perfil',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Image.asset(
                    'assets/icons/invoice.png',
                    height: 30,
                    width: 30,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Pagamentos',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Image.asset('assets/icons/share.png'),
                  const SizedBox(width: 10),
                  Text(
                    'Convidar amigos',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 60),

              Row(
                children: [
                  Image.asset('assets/icons/logout.png'),
                  const SizedBox(width: 10),
                  Text(
                    'Sair do app',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      );
    },
  );
}
