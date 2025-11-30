import 'package:flutter/material.dart';

class Myprofil extends StatelessWidget {
  const Myprofil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title:
              const Text('My Profil', style: TextStyle(color: Colors.white)),
          backgroundColor: const Color.fromARGB(255, 251, 103, 197),
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Column(
            children: [
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(200),
                  child: Image.asset("images/marsha.jpeg"),
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              const Text("Marsha siti ropeah",
                  style: TextStyle(fontSize: 24)),
              const Text(
                "Sedang Bermain",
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
                        backgroundColor: WidgetStatePropertyAll(Color.fromARGB(255, 251, 103, 197))
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.call, color: Colors.white,),
                      label: const Text('Call', style: TextStyle(color: Colors.white))),
                  ElevatedButton.icon(
                      style: const ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Color.fromARGB(255, 251, 103, 197))
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.map, color: Colors.white,),
                      label: const Text('Route', style: TextStyle(color: Colors.white))),
                  ElevatedButton.icon(
                     style: const ButtonStyle(
                        backgroundColor: WidgetStatePropertyAll(Color.fromARGB(255, 251, 103, 197))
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
