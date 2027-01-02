import 'package:material_ui/material_ui.dart';
import 'package:memocam/theme/app_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkPurple,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                'assets/images/MemoCamLogo.png',
                width: 300,
              ),
              const SizedBox(height: 40),
              Text('Username', style: TextStyle(color: AppColors.orange, fontSize: 16)),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.light,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.zero,
                  ),
                  hintText: 'Username',
                ),
              ),
              const SizedBox(height: 20),
              Text('Password', style: TextStyle(color: AppColors.orange, fontSize: 16)),
              TextField(
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.light,
                  border: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.zero,
                  ),
                  hintText: 'Password',
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.light.withOpacity(0.3)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text(
                    'Log in',
                    style: TextStyle(
                      color: AppColors.orange,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Center(
                child: Text('Forgot Password?', style: TextStyle(color: AppColors.orange, fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}