
import 'package:flutter/material.dart';

class ExpensesScreen extends StatelessWidget {
  const ExpensesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Expenses")),
      body: ListView(
        children: const [
          ListTile(
            title: Text("Fuel"),
            subtitle: Text("500 EGP"),
          ),
          ListTile(
            title: Text("Office"),
            subtitle: Text("1200 EGP"),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}
