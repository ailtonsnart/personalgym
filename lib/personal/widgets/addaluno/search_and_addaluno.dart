import 'package:flutter/material.dart';
import 'package:personalgym/personal/widgets/addaluno/add_aluno.dart';

class SearchAndAddaluno extends StatefulWidget {
  const SearchAndAddaluno({super.key});

  @override
  State<SearchAndAddaluno> createState() => _SearchAndAddalunoState();
}

class _SearchAndAddalunoState extends State<SearchAndAddaluno> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF2C2C2C),
                borderRadius: BorderRadius.circular(20),
              ),
              child: TextField(
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Pesquisar alunos',
                  hintStyle: TextStyle(color: Colors.white54, fontSize: 18),
                  prefixIcon: Icon(Icons.search, color: Colors.green, size: 30),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),

          const SizedBox(width: 10),

          ElevatedButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddAluno()),
              );
            },
            icon: Icon(Icons.person_add, size: 20, color: Colors.white),
            label: const Text(
              'Adicionar Aluno',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
