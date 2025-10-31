import 'package:flutter/material.dart';

class SectionOptionsPersonal extends StatelessWidget {
  const SectionOptionsPersonal({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          _sectionOptionsContext(
            image: Image.asset('assets/icons/training.png'),
            text: 'Adicionar treinos',
            icon: Icon(Icons.add, size: 28),
          ),

          _sectionOptionsContext(
            image: Image.asset('assets/icons/biblioteca.png'),
            text: 'Biblioteca de treinos',
            icon: Icon(Icons.chevron_right_outlined),
          ),
        ],
      ),
    );
  }
}

class _sectionOptionsContext extends StatelessWidget {
  final Image image;
  final String text;
  final Icon icon;
  const _sectionOptionsContext({
    super.key,
    required this.image,
    required this.text,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 43, 43, 43),
        borderRadius: BorderRadius.all(Radius.circular(15)),
      ),
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              image,
              const SizedBox(width: 10),
              Text(text, style: TextStyle(fontSize: 14)),
            ],
          ),
          icon,
        ],
      ),
    );
  }
}
