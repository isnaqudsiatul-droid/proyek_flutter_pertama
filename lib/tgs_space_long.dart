import 'package:flutter/material.dart';

class SpacedLong extends StatelessWidget {
  const SpacedLong({super.key});

  @override
  Widget build(BuildContext context) {

    const spacedColors = [
      Colors.blue,
      Colors.green,
      Colors.yellow,
      Colors.orange
    ];
    final longItems = List<String>.generate(100, (i) => 'Item ${i + 1}');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Spaced & Long List')),
        body: ListView(
          padding: const EdgeInsets.all(10),
          children: [
            const Text( 
              '1. List dengan Spasi Merata',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            SizedBox( 
              height: 450,
              child: LayoutBuilder(
                builder: (context, constraints){
                  return SingleChildScrollView(
                    child: ConstrainedBox(
                      constraints: BoxConstraints( 
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column( 
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: List.generate(4, (index) {
                          return Card ( 
                            color: spacedColors[index], 
                            child: SizedBox( 
                              height: 100,
                              child: Center ( 
                              child: Text ( 
                                'Item ${index + 1}',
                                style: const TextStyle ( 
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ), 
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                );
              },
            )
          )
          ]
          )
          );
    }
  }
                  
              