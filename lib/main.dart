import 'package:flutter/material.dart';
import 'package:notepad_app/screen/login_screen.dart';
import 'package:notepad_app/screen/notes_screen.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final auth = AuthProvider();
  await auth.loadToken();
  runApp(ChangeNotifierProvider.value(value: auth, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notepad App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: context.watch<AuthProvider>().isLoggedIn
          ? const NotesScreen()
          : const LoginScreen(),
    );
  }
}
