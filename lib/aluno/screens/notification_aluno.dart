import 'package:flutter/material.dart';
import 'package:personalgym/aluno/widgets/notification_screen_aluno/header_notification.dart';

class NotificationAluno extends StatefulWidget {
  const NotificationAluno({super.key});

  @override
  State<NotificationAluno> createState() => _NotificationAlunoState();
}

class _NotificationAlunoState extends State<NotificationAluno> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 17, 17, 17),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            HeaderNotification(),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(children: [
                      
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
