import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'signup_page.dart'; // Import SignUpPage
import 'map_page.dart';

class SignInPage extends StatefulWidget {
  @override
  _SignInPageState createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool showPassword = false;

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

  void signIn() async {
    final email = emailController.text;
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showAlert(context, 'Please fill in all fields');
      return;
    }

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MapPage()),
      );
    } on FirebaseAuthException catch (e) {
      _showAlert(context, e.message ?? 'An error occurred');
    }
  }

  void signInWithGoogle() {
    print('Google Sign In clicked');
    _showAlert(context, 'Google Sign-In would be implemented here');
  }

  void forgotPassword() {
    _showPrompt(context, 'Enter your email to reset password:', (email) {
      if (email != null && email.isNotEmpty) {
        print('Password reset requested for: $email');
        _showAlert(context, 'Password reset link would be sent to $email');
      }
    });
  }

  void goToSignUp() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => SignUpPage()),
    );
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

  void _showPrompt(
      BuildContext context, String title, Function(String?) onSubmit) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              onSubmit(controller.text);
            },
            child: const Text('Submit'),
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
                  'Welcome Back',
                  style: TextStyle(
                    color: Color(0xFFe26119), // Changed from 0xFFFF5722
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Sign in to discover customers',
                  style: TextStyle(
                    color: Color(0xFF93CBD5), // Changed from 0xFFFFAB91
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 30),

                // Email
                _buildTextField('Email Address', emailController, 'Enter your email'),

                const SizedBox(height: 20),

                // Password
                _buildPasswordField('Password', passwordController, 'Enter your password'),

                const SizedBox(height: 10),

                // Forgot Password
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: forgotPassword,
                    child: const Text(
                      'Forgot Password?',
                      style: TextStyle(
                        color: Color(0xFFf7ce8e), // Changed from 0xFFFF8A65
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // Sign In button
                ElevatedButton(
                  onPressed: signIn,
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
                      'Sign In',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(height: 25),

                // Divider
                Row(
                  children: [
                    const Expanded(child: Divider(color: Color(0x4D93CBD5), thickness: 1)), // Changed from 0x4DFFAB91
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'or continue with',
                        style: TextStyle(color: Color(0xFF93CBD5)), // Changed from 0xFFFFAB91
                      ),
                    ),
                    const Expanded(child: Divider(color: Color(0x4D93CBD5), thickness: 1)), // Changed from 0x4DFFAB91
                  ],
                ),
                const SizedBox(height: 25),

                // Google Button
                ElevatedButton.icon(
                  onPressed: signInWithGoogle,
                  icon: const Icon(Icons.login, color: Color(0xFF28373B)), // Changed from Colors.black
                  label: const Text(
                    'Sign in with Google',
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

                // Sign Up link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(color: Color(0xFF93CBD5)), // Changed from 0xFFFFAB91
                    ),
                    GestureDetector(
                      onTap: goToSignUp,
                      child: const Text(
                        'Sign up',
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
              borderSide: const BorderSide(color: Color(0xFFe26119), width: 2), // Changed from 0xFFFF5722
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPasswordField(String label, TextEditingController controller, String hint) {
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
          obscureText: !showPassword,
          style: const TextStyle(color: Color(0xFFfefefe)), // Changed from Colors.white
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Colors.grey),
            filled: true,
            fillColor: const Color(0xCC28373B), // Changed from 0xCC1A1A1A
            suffixIcon: TextButton(
              onPressed: togglePassword,
              child: Text(
                showPassword ? 'Hide' : 'Show',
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