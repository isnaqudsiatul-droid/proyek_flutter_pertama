import 'package:flutter/material.dart';

class Counterpage extends StatefulWidget {
  const Counterpage({super.key});

  @override
  State<Counterpage> createState() => _CounterpageState();
}

class _CounterpageState extends State<Counterpage> {
  int counter = 0;

  void increment() {
    setState(() {
      counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Page', style: TextStyle(color: Colors.white),),
        backgroundColor: const Color.fromARGB(255, 245, 128, 167),
      ),
      body: Center(
        child:Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Nilai Counter: $counter'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: increment,
              style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 245, 128, 167)),
              child: const Text('Tambah Nilai', style: TextStyle(color: Colors.white),
            ),
            ),
          ],
      ),
    )
    );
  }
}