import 'package:app/signin_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart' show DefaultFirebaseOptions;

class SignUpPage extends StatefulWidget {
  @override
  _SignUpPageState createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();

  bool showPassword = false;
  bool showConfirmPassword = false;

  @override
  void initState() {
    super.initState();
    Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  }

  void togglePassword() {
    setState(() {
      showPassword = !showPassword;
    });
  }

  void toggleConfirmPassword() {
    setState(() {
      showConfirmPassword = !showConfirmPassword;
    });
  }

  void signUp() async{
    final name = nameController.text;
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirmPassword = confirmPasswordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      _showAlert(context, 'Please fill in all fields');
      return;
    }
    if (password != confirmPassword) {
      _showAlert(context, 'Passwords do not match');
      return;
    }
    try{
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  SignInPage()),
      );
    }
    catch(e){
      _showAlert(context, 'Error: $e');
    }
  }

  void signUpWithGoogle() {
    print('Google Sign Up clicked');
    _showAlert(context, 'Google Sign-Up would be implemented here');
  }

  void goToSignIn() {
    Navigator.pop(context); // Go back to sign in page
  }

  void _showAlert(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF28373B), // Changed from Colors.black
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(40),
          margin: const EdgeInsets.symmetric(horizontal: 20),
          constraints: const BoxConstraints(maxWidth: 400),
          decoration: BoxDecoration(
            color: const Color(0xFF4395A3), // Changed from 0xE62D1810
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: const Color(0x4De26119)), // Changed from 0x4DFF5722
            boxShadow: const [
              BoxShadow(
                color: Color(0x33e26119), // Changed from 0x33FF5722
                blurRadius: 40,
                offset: Offset(0, 20),
              )
            ],
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text(
                  'Create Account',
                  style: TextStyle(
                    color: Color(0xFFe26119), // Changed from 0xFFFF5722
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Sign up to get started',
                  style: TextStyle(
                    color: Color(0xFF93CBD5), // Changed from 0xFFFFAB91
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 30),

                // Name
                _buildTextField('Full Name', nameController, 'Enter your name'),
                const SizedBox(height: 20),

                // Email
                _buildTextField('Email Address', emailController, 'Enter your email'),
                const SizedBox(height: 20),

                // Password
                _buildPasswordField(
                  'Password',
                  passwordController,
                  'Enter your password',
                  showPassword,
                  togglePassword,
                ),
                const SizedBox(height: 20),

                // Confirm Password
                _buildPasswordField(
                  'Confirm Password',
                  confirmPasswordController,
                  'Re-enter your password',
                  showConfirmPassword,
                  toggleConfirmPassword,
                ),
                const SizedBox(height: 25),

                // Sign Up button
                ElevatedButton(
                  onPressed: signUp,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(15),
                    backgroundColor: const Color(0xFFe26119), // Changed from 0xFFFF5722
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    shadowColor: const Color(0x66e26119), // Changed from 0x66FF5722
                    elevation: 10,
                  ),
                  child: const Center(
                    child: Text(
                      'Sign Up',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // Divider
                Row(
                  children: const [
                    Expanded(child: Divider(color: Color(0x4D93CBD5), thickness: 1)), // Changed from 0x4DFFAB91
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'or continue with',
                        style: TextStyle(color: Color(0xFF93CBD5)), // Changed from 0xFFFFAB91
                      ),
                    ),
                    Expanded(child: Divider(color: Color(0x4D93CBD5), thickness: 1)), // Changed from 0x4DFFAB91
                  ],
                ),
                const SizedBox(height: 25),

                // Google Sign Up Button
                ElevatedButton.icon(
                  onPressed: signUp,
                  icon: const Icon(Icons.login, color: Color(0xFF28373B)), // Changed from Colors.black
                  label: const Text(
                    'Sign up with Google',
                    style: TextStyle(color: Color(0xFF28373B)), // Changed from Colors.black
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFfefefe), // Changed from Colors.white
                    padding: const EdgeInsets.all(15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                ),
                const SizedBox(height: 25),

                // Already have account
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account? ",
                      style: TextStyle(color: Color(0xFF93CBD5)), // Changed from 0xFFFFAB91
                    ),
                    GestureDetector(
                      onTap: ()=> Navigator.pop(context),

                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          color: Color(0xFFe26119), // Changed from 0xFFFF5722
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF93CBD5), // Changed from 0xFFFFAB91
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          style: const TextStyle(color: Color(0xFFfefefe)), // Changed from Colors.white
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: const Color(0xCC28373B), // Changed from 0xCC1A1A1A
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0x4De26119), width: 2), // Changed from 0x4DFF5722
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFe26119), width: 2), // Changed from Colors.yellow
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(String label, TextEditingController controller,
      String hint, bool show, VoidCallback toggle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF93CBD5), // Changed from 0xFFFFAB91
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          obscureText: !show,
          style: const TextStyle(color: Color(0xFFfefefe)), // Changed from Colors.white
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: const Color(0xCC28373B), // Changed from 0xCC1A1A1A
            suffixIcon: TextButton(
              onPressed: toggle,
              child: Text(
                show ? 'Hide' : 'Show',
                style: const TextStyle(color: Color(0xFFf7ce8e)), // Changed from 0xFFFF8A65
              ),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0x4De26119), width: 2), // Changed from 0x4DFF5722
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFe26119), width: 2), // Changed from 0xFFFF5722
            ),
          ),
        ),
      ],
    );
  }
}