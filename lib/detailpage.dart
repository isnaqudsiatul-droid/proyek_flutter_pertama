import 'package:flutter/material.dart';
import 'package:proyek_flutter_pertama/halaman3.dart';
import 'package:proyek_flutter_pertama/latihan.dart';

class Detailpage extends StatelessWidget {
  final String nama;
  final String kelas;
  const Detailpage({super.key, required this.nama, required this.kelas});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman 2'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Selamat datang, $nama'),
            const SizedBox(height: 10),
            Text('Kelas Anda: $kelas'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, (builder: (context) => const HomePage()));
              },
              child: const Text('Pergi ke Halaman Sebelumnya'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => const Halaman3()));
              },
              child: const Text('Pergi ke Halaman 3'),
            ),
          ],
        )
      ),
    );
  }
}