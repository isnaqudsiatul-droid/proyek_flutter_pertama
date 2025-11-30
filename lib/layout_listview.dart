import 'package:flutter/material.dart';

class Pppp extends StatelessWidget {
  const Pppp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
            title: const Text("Listview Vertikal")), // Hapus const di sini
        body: SingleChildScrollView(
          child: Column(
            children: [
              const Text('Menu Aplikasi'),
              const ListTile(
                  leading: Icon(Icons.access_alarm),
                  title: Text('Akses Alarm 1')),
              const ListTile(
                  leading: Icon(Icons.access_alarm),
                  title: Text('Akses Alarm 2')),
              const ListTile(
                  leading: Icon(Icons.access_alarm),
                  title: Text('Akses Alarm 3')),
              const Text('Warna Horizontal'),
              SizedBox(
                height: 150,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    Container(width: 100, color: Colors.amber),
                    Container(width: 100, color: Colors.red),
                    Container(width: 100, color: Colors.green),
                    Container(width: 100, color: Colors.blue),
                  ],
                ),
              ),
              const Text('Grid View'),
              GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  children: List.generate(6, (index) {
                    int num = index + 1;
                    return Center(
                      child: Text(
                        'Item $num',
                        style: const TextStyle(color: Colors.amber),
                      ),
                    );
                  }))
            ],
          ),
        ));
  }
}
