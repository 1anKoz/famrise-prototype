import 'package:flutter/material.dart';

class Layout extends StatelessWidget {
  final Widget body;

  const Layout({super.key, required this.body});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('famrising'),
      ),
      body: Center(
        child: body,
      ),
    );
  }
}
