import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  String? _emailError;
  String? _passwordError;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sign Up')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Create your account', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 24),
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: 'Email',
                errorText: _emailError,
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              decoration: InputDecoration(
                labelText: 'Password',
                errorText: _passwordError,
              ),
              obscureText: true,
            ),
            SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  final email = _emailController.text;
                  final password = _passwordController.text;
                  setState(() {
                    _emailError = null;
                    _passwordError = null;
                  });
                  // Email validation
                  final emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.[a-zA-Z]{2,}$');
                  if (!emailRegex.hasMatch(email)) {
                    setState(() {
                      _emailError = 'Please enter a valid email address';
                    });
                    return;
                  } else {
                    setState(() {
                      _emailError = null;
                    });
                  }
                  // Password validation: at least 8 chars, one uppercase, one special char
                  final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*[!@#\$&*~]).{8,}$');
                  if (!passwordRegex.hasMatch(password)) {
                    setState(() {
                      _passwordError = 'Min 8 chars, 1 uppercase, 1 special char';
                    });
                    return;
                  } else {
                    setState(() {
                      _passwordError = null;
                    });
                  }
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('User Info'),
                      content: Text('Email: $email\nPassword: $password'),
                      actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text('OK'))],
                    ),
                  );
                },
                child: Text('Sign Up'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
