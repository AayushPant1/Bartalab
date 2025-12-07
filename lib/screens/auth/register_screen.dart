import 'package:flutter/material.dart';
import 'login_screen.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_textfield.dart';
import '../widgets/custom_snackbar.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _register() {
    if (nameController.text.isEmpty ||
        phoneController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      CustomSnackbar.show(context, 'Please fill all fields', type: SnackbarType.error);
    } else {
      CustomSnackbar.show(context, 'Account Created', type: SnackbarType.success);
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => LoginScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade700, Colors.purple.shade400],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.chat_bubble,
                    size: 100,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Create Your Account',
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Sign up to start chatting with friends',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Name field
                  CustomTextField(
                    hint: 'Name',
                    controller: nameController,
                    prefixIcon: Icons.person,
                    filledColor: Colors.white,
                    shadow: true,
                  ),
                  const SizedBox(height: 20),

                  // Phone field
                  CustomTextField(
                    hint: 'Phone',
                    controller: phoneController,
                    prefixIcon: Icons.phone,
                    filledColor: Colors.white,
                    shadow: true,
                  ),
                  const SizedBox(height: 20),

                  // Email field
                  CustomTextField(
                    hint: 'Email',
                    controller: emailController,
                    prefixIcon: Icons.email,
                    filledColor: Colors.white,
                    shadow: true,
                  ),
                  const SizedBox(height: 20),

                  // Password field
                  CustomTextField(
                    hint: 'Password',
                    controller: passwordController,
                    obscureText: true,
                    prefixIcon: Icons.lock,
                    filledColor: Colors.white,
                    shadow: true,
                  ),
                  const SizedBox(height: 30),

                  // Register Button
                  CustomButton(
                    text: 'Register',
                    onPressed: _register,
                    gradient: LinearGradient(
                      colors: [Colors.purple.shade500, Colors.blue.shade600],
                    ),
                    borderRadius: 30,
                    height: 50,
                  ),
                  const SizedBox(height: 20),

                  // Login link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Already have an account?',
                        style: TextStyle(color: Colors.white70),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LoginScreen()));
                        },
                        child: const Text(
                          'Login',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
