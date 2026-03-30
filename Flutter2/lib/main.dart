import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyApp();
}

class _MyApp extends State<MyApp> {
  String imagenActual = 'assets/KUH6WRZO5NPRBE3F234Y32QNPA.jpg';

  void cambiar() {
    setState(() {
      if (imagenActual == 'assets/KUH6WRZO5NPRBE3F234Y32QNPA.jpg') {
        imagenActual = 'assets/luffy-gear-4-x1uq3owy2kblisc4.jpg';
      } else if (imagenActual == 'assets/luffy-gear-4-x1uq3owy2kblisc4.jpg') {
        imagenActual = 'assets/KUH6WRZO5NPRBE3F234Y32QNPA.jpg';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Contador',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Alternando Imagen'),
          backgroundColor: Colors.lightGreen,
        ),
        body: ListView(
          children: [
            Container(
              margin: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 50),
                  Image.asset(imagenActual),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: cambiar,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.lightGreen,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Cambiar Imagen'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
