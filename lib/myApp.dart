import 'package:flutter/material.dart';

import 'counterApp.dart';
class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Counter App",
      home: Counterapp(),
    );
  }
}
