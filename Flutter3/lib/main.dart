import 'package:flutter/material.dart';
import 'dart:math';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApp();
}

class _MyApp extends State<MyApp> {
  int numero = 0;
  void aleatorio() {
    setState(() {
      numero = Random().nextInt(100) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contador',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Número aleatorio'),
          backgroundColor: Colors.lightGreen,
        ),
        body: Cente r(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('$numero', style: TextStyle(fontSize: 50)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: aleatorio,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.lightGreen,
                  foregroundColor: Colors.white,
                ),
                child: const Text(
                  'Qué número saldrá?',
                  style: TextStyle(fontSize: 20),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
