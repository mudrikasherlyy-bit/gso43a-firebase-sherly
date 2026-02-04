import 'package:firebase_sherly/services/auth_service.dart';
import 'package:firebase_sherly/services/google_auth_service.dart';
import 'package:flutter/material.dart';
import 'package:sign_in_button/sign_in_button.dart';

class SignupCard extends StatefulWidget {
  @override
  State<SignupCard> createState() => _SignupCardState();
}

class _SignupCardState extends State<SignupCard> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  final GoogleAuthService _googleAuthService = GoogleAuthService();

  Future<void> _handleSignUp() async {
    await _authService.signUp(
      _emailController.text,
      _passwordController.text,
      _nameController.text,
    );
  }

  Future<void> _handleGoogleSignIn() async {
    await _googleAuthService.signInWithGoogle();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        margin: EdgeInsets.all(20.0),
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              TextField(
                controller: _nameController,
                decoration: InputDecoration(labelText: 'Full Name'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(labelText: 'Email'),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _passwordController,
                decoration: InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              SizedBox(height: 20),
              ElevatedButton(onPressed: _handleSignUp, child: Text('Signup')),
              SignInButton(
                Buttons.google,
                text: "Sign up with Google",
                onPressed: _handleGoogleSignIn,
              )
            ],
          ),
        ),
      ),
    );
  }
}