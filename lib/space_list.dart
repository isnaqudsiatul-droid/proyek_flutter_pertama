import 'package:flutter/material.dart';

class SpaceList extends StatelessWidget {
  const SpaceList({super.key});

  @override
  Widget build(BuildContext context) {

    int itemCount = 4;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Space List',
          style: TextStyle(color: const Color.fromARGB(255, 236, 234, 234))
          ),
          backgroundColor: Colors.pink,
          centerTitle: true,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(  
                mainAxisAlignment: MainAxisAlignment.spaceBetween, 
                crossAxisAlignment: CrossAxisAlignment.stretch, 
                children: List.generate( 
                  itemCount, (index) => Card(
                      color: Colors.blue,
                      margin: const EdgeInsets.all(16),
                    child: SizedBox( 
                      height: 100,
                      child: Center(
                      child: Text( 
                        'Item $index',
                      ),
                      ),
                    ),
                  ),
                )
              )
              )
          );
        }
        )
    );
  }
}