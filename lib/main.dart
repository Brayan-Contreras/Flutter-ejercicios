import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Saludo()));
}

class Saludo extends StatefulWidget {
  const Saludo({super.key});

  @override
  State<Saludo> createState() => _SaludoState();
}

class _SaludoState extends State<Saludo> {
  late Future<String> _futuro;

  @override
  initState() {
    super.initState();
    _futuro = Saludar();
  }

  Future<String> Saludar() async {
    await Future.delayed(Duration(seconds: 2));
    return '¡Hola desde el futuro!';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FutureBuilder<String>(
          future: _futuro,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return CircularProgressIndicator();
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else {
              return Text(snapshot.data ?? '');
            }
          },
        ),
      ),
    );
  }
}
