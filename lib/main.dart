import 'package:flutter/material.dart';
import 'package:personalgym/escolha/screens/screen_escolha.dart';
import 'package:personalgym/personal/screens/add_aluno_personal.dart';
import 'package:personalgym/personal/screens/login_personal.dart';
import 'package:personalgym/personal/widgets/addaluno/add_aluno.dart';
import 'package:personalgym/themes/my_theme.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PersonalGym',
      theme: MyTheme,
      home: ScreenEscolha(),
    );
  }
}
