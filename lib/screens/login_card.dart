import 'package:firebase_sherly/screens/home_page.dart';
import 'package:firebase_sherly/services/auth_service.dart';
import 'package:firebase_sherly/services/google_auth_service.dart';
import 'package:flutter/material.dart';
import 'package:sign_in_button/sign_in_button.dart';

class LoginCard extends StatefulWidget {
  @override
  State<LoginCard> createState() => _LoginCardState();
}

class _LoginCardState extends State<LoginCard> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final AuthService _authService = AuthService();
  final GoogleAuthService _googleAuthService = GoogleAuthService();

  Future<void> _handleLogin() async {
    await _authService.signIn(_emailController.text, _passwordController.text);
    Navigator.pushReplacement(
      context, 
      MaterialPageRoute(builder: (context) => HomePage()),
    );
  }

  Future<void> _handleGoogleSignIn() async {
    await _googleAuthService.signInWithGoogle();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomePage(),)
    );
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
              ElevatedButton(onPressed: _handleLogin, child: Text('Login')),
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
