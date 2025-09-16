import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Demo Layout Flutter")),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.view_list),
            title: const Text("ListView Vertikal"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LayoutListview()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.swap_horiz),
            title: const Text("ListView Horizontal"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LayoutHorizontal()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.grid_on),
            title: const Text("GridView"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LayoutGridview()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class LayoutListview extends StatelessWidget {
  const LayoutListview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ListView Vertikal")),
      body: ListView(
        children: const <Widget>[
          ListTile(leading: Icon(Icons.map), title: Text('Map')),
          ListTile(leading: Icon(Icons.photo_album), title: Text('Album')),
          ListTile(leading: Icon(Icons.phone), title: Text('Phone')),
        ],
      ),
    );
  }
}

class LayoutHorizontal extends StatelessWidget {
  const LayoutHorizontal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Listview Horizontal")),// AppBar
      body: SizedBox(
        height: 200,
        child: ListView(
          scrollDirection: Axis.horizontal,
          children: <Widget>[
            Container(width: 160, color: Colors.red),
            Container(width: 160, color: Colors.blue),
            Container(width: 160, color: Colors.green),
            Container(width: 160, color: Colors.yellow),
            Container(width: 160, color: Colors.orange),
          ],
        ),
       ),
    );
  }
}

class LayoutGridview extends StatelessWidget {
  const LayoutGridview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Contoh GridView")),
      body: GridView.count(
        crossAxisCount: 2,
        children: List.generate(6, (index) {
          return Center(
            child: Text('Item $index', style: const TextStyle(fontSize: 20)),
          );
        }),
      ),
    );
  }
}
