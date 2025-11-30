import 'package:flutter/material.dart';
import 'package:proyek_flutter_pertama/detailpage.dart';
import 'package:proyek_flutter_pertama/halaman3.dart';

class Halaman1 extends StatelessWidget {
  final String nama = "Isnis";
  final String kelas = "XI RPL 1";
  const Halaman1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context, 
                  MaterialPageRoute(builder: 
                  (context) => Detailpage(nama: nama, kelas: kelas)),
                  );
              },
              child: const Text('Pergi ke Halaman 2'),
            ),
              const SizedBox(height: 20),
              ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context) => Halaman3()));
              },
              child: const Text('Pergi ke Halaman 3'),
            ),
          ],
        )
      ),
    );
  }
}