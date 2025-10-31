import 'package:flutter/material.dart';

class SectionOptions extends StatelessWidget {
  const SectionOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _sectionOptionsContext(
                text: 'Avaliações',
                image: Image.asset('assets/icons/avaliation.png'),
              ),

              _sectionOptionsContext(
                text: 'Dieta',
                image: Image.asset('assets/icons/diet.png'),
              ),
            ],
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _sectionOptionsContext(
                text: 'Progresso',
                image: Image.asset('assets/icons/progresss.png'),
              ),

              _sectionOptionsContext(
                text: 'Arquivos',
                image: Image.asset('assets/icons/files.png'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _sectionOptionsContext extends StatelessWidget {
  final Image image;
  final String text;
  const _sectionOptionsContext({
    super.key,
    required this.image,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 180,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 43, 43, 43),
        borderRadius: BorderRadius.all(Radius.circular(15)),
      ),
      margin: const EdgeInsets.only(top: 20),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          image,
          const SizedBox(width: 10),
          Text(text, style: TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
