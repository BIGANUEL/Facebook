import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1️⃣ Lock icon (Authentication)
            Image.asset('assets/lock.jpeg', height: 80),
            const SizedBox(height: 20),

            const TextField(
              decoration: InputDecoration(
                labelText: 'Username',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {},
              child: const Text('Sign In'),
            ),

            const SizedBox(height: 20),
            const Text('Or continue with'),
            const SizedBox(height: 10),

            // 2️⃣ Google & 3️⃣ Apple (Federated Login)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/google.jpeg', height: 40),
                const SizedBox(width: 20),
                Image.asset('assets/apple.jpeg', height: 40),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
