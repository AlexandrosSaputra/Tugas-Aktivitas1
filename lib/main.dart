import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Praktikum PAB',
      home: const WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              SizedBox(height: 40),

              Text(
                'Welcome to',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(
                'PRAKTIKUM PAB 2023',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),

              SizedBox(height: 50),

              Text(
                '1462300235',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 25),

              Image.asset(
                'assets/images/img1.png',
                width: 220,
                height: 220,
                fit: BoxFit.contain,
              ),

              SizedBox(height: 35),

              Text(
                'Alexandros Saputra',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Spacer(),

              SizedBox(
                width: 230,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    print('Tombol Masuk ditekan');
                  },
                  child: Text('Masuk'),
                ),
              ),

              SizedBox(height: 45),
            ],
          ),
        ),
      ),
    );
  }
}