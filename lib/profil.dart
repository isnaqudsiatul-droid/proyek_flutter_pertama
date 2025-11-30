import 'package:flutter/material.dart';

class ProfilSaya extends StatelessWidget {
  const ProfilSaya({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title:
              const Text('Profile Saya', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Column(
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(200),
                  child: Image.asset("images/krtn1.jpeg"),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              const Text("Isna Qudsiatul Aulia",
                  style: TextStyle(fontSize: 24)),
              const Text(
                "Sedang Belajar",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(
                height: 12,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                     style: const ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.blue)
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.call, color: Colors.white,),
                      label: const Text('Call', style: TextStyle(color: Colors.white))),
                  ElevatedButton.icon(
                      style: const ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.blue)
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.map, color: Colors.white,),
                      label: const Text('Route', style: TextStyle(color: Colors.white))),
                  ElevatedButton.icon(
                     style: const ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Colors.blue)
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.share, color: Colors.white,),
                      label: const Text('Share', style: TextStyle(color: Colors.white))),
                ],
              )
            ],
          ),
        ));
  }
}
