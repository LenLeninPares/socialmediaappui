import 'package:flutter/material.dart';
import 'pages/homepage.dart';

void main() {
  runApp(const BourissMedia());
}

class BourissMedia extends StatelessWidget {
  const BourissMedia({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bouriss Media',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const HomePage(),
    );
  }
}