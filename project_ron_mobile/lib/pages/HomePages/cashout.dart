import 'package:flutter/material.dart';

class Cashout extends StatelessWidget {
  const Cashout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cash-In Page'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          children: const [
            SizedBox(height: 30),
            Text('About Page', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            Text(
              'This Application is a work in progress',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            SizedBox(height: 30),
            Text(
              'Version 1.0.0',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
            ),
          ],
        ),
      ),
    );
  }
}
