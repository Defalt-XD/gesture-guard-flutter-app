// Import necessary packages
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_page.dart';

// SignupPage is a stateful widget for user registration
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

// State class for SignupPage
class _SignupPageState extends State<SignupPage> {
  // Controllers for text fields
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    // Dispose controllers to free resources
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Build the signup page UI
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
                'Assets/images/signup.jpg'), // Add your image path here
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          margin: const EdgeInsets.all(14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _header(),
              _inputFields(),
              _signupButton(context),
              const Center(child: Text("Or")),
              _googleSignInButton(),
              _login(context),
            ],
          ),
        ),
      ),
    );
  }

  // Header section of the signup page
  Widget _header() {
    return const Column(
      children: [
        SizedBox(height: 1.0),
        Text(
          "Sign up",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 1),
        Text(
          "Create your account",
          style: TextStyle(
              fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black45),
        ),
      ],
    );
  }

  // Input fields for username, email, password, and confirm password
  Widget _inputFields() {
    return Column(
      children: [
        TextField(
          controller: usernameController,
          decoration: const InputDecoration(
              hintText: "Username",
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(18)),
                  borderSide: BorderSide.none),
              fillColor: Color.fromARGB(25, 128, 0, 128),
              filled: true,
              prefixIcon: Icon(Icons.person)),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: emailController,
          decoration: const InputDecoration(
              hintText: "Email",
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(18)),
                  borderSide: BorderSide.none),
              fillColor: Color.fromARGB(25, 128, 0, 128),
              filled: true,
              prefixIcon: Icon(Icons.email)),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: passwordController,
          decoration: const InputDecoration(
            hintText: "Password",
            border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(18)),
                borderSide: BorderSide.none),
            fillColor: Color.fromARGB(25, 128, 0, 128),
            filled: true,
            prefixIcon: Icon(Icons.lock),
          ),
          obscureText: true,
        ),
        const SizedBox(height: 5),
        TextField(
          controller: confirmPasswordController,
          decoration: const InputDecoration(
            hintText: "Confirm Password",
            border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(18)),
                borderSide: BorderSide.none),
            fillColor: Color.fromARGB(25, 128, 0, 128),
            filled: true,
            prefixIcon: Icon(Icons.lock),
          ),
          obscureText: true,
        ),
      ],
    );
  }

  // Signup button
  Widget _signupButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 80),
        child: ElevatedButton(
          onPressed: () async {
            final email = emailController.text.trim();
            final password = passwordController.text.trim();
            final confirmPassword = confirmPasswordController.text.trim();
            if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Please fill all fields.')),
              );
              return;
            }
            if (password != confirmPassword) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Passwords do not match')),
              );
              return;
            }
            final success = await UserStore.signup(email, password);
            if (success) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Signup successful! Please login.')),
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginPage()),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Email already exists')),
              );
            }
          },
          child: const Text(
            "Sign up",
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }

  // Google sign-in button
  Widget _googleSignInButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      child: ElevatedButton(
        onPressed: () {
          // Add Google sign-in logic here
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 1),
          child: const Text(
            "Sign in with Google",
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }

  // Login navigation
  Widget _login(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Already have an account?",
          style: TextStyle(
              color: Colors.white, fontSize: 17, fontWeight: FontWeight.bold),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text(
            "Login",
            style: TextStyle(
                color: Colors.black, fontSize: 17, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}

// UserStore class for managing user data
class UserStore {
  static const String _usersKey = 'users';

  // Read users from shared preferences
  static Future<List<Map<String, String>>> _readUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final usersString = prefs.getString(_usersKey);
    if (usersString == null) return [];
    final List<dynamic> usersJson = jsonDecode(usersString);
    return usersJson.map((e) => Map<String, String>.from(e)).toList();
  }

  // Write users to shared preferences
  static Future<void> _writeUsers(List<Map<String, String>> users) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_usersKey, jsonEncode(users));
  }

  // Signup method
  static Future<bool> signup(String email, String password) async {
    final users = await _readUsers();
    if (users.any((u) => u['email'] == email)) return false;
    users.add({'email': email, 'password': password});
    await _writeUsers(users);
    return true;
  }

  // Login method
  static Future<bool> login(String email, String password) async {
    final users = await _readUsers();
    return users.any((u) => u['email'] == email && u['password'] == password);
  }
}
