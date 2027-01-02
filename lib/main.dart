import 'package:material_ui/material_ui.dart';
import 'package:memocam/screens/login_screen.dart';
import 'package:memocam/theme/app_theme.dart';

void main() {
  runApp(const MemoCamApp());
}

class MemoCamApp extends StatelessWidget {
  const MemoCamApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MemoCam',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const LoginScreen(),
    );
  }
}
