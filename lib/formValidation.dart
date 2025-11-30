import 'package:flutter/material.dart';
import 'package:proyek_flutter_pertama/detailform.dart';

class Formvalidation extends StatefulWidget {
  const Formvalidation({super.key});

  @override
  State<Formvalidation> createState() => _FormvalidationState();
}

class _FormvalidationState extends State<Formvalidation> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Validation"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child:  Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(label: Text('Nama'), hintText: ('Masukkan nama lengkap')),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong';
                  }
                  return null;
                },
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    String nama = nameController.text;
                    String kelas = '17';
                    Navigator.push(
                      context, MaterialPageRoute(builder: (context) => Detailform(nama: nama, kelas: kelas))
                    );
                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   const SnackBar(content: Text('Data Valid')),
                    // );
                  }
                }, child: const Text('Submit'))
            ],
          )
        ),
      )  
    );
  }
}