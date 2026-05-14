
import 'package:flutter/material.dart';
import 'expenses_screen.dart';
import 'custody_screen.dart';
import 'settings_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  double custodyAmount = 50000;
  double expenses = 15000;
  bool active = true;

  @override
  Widget build(BuildContext context) {
    double balance = custodyAmount - expenses;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Custody Dashboard"),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Custody Manager PRO",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 10),
                  Text("Developer: مصطفى شهاب"),
                  Text("+201015942681"),
                ],
              ),
            ),
            ListTile(
              title: const Text("Expenses"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ExpensesScreen()));
              },
            ),
            ListTile(
              title: const Text("Custody"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const CustodyScreen()));
              },
            ),
            ListTile(
              title: const Text("Settings"),
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SettingsScreen()));
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                title: const Text("Total Custody"),
                trailing: Text("$custodyAmount EGP"),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text("Total Expenses"),
                trailing: Text("$expenses EGP"),
              ),
            ),
            Card(
              child: ListTile(
                title: const Text("Current Balance"),
                trailing: Text("$balance EGP"),
              ),
            ),
            const SizedBox(height: 20),
            SwitchListTile(
              title: const Text("Custody Active"),
              value: active,
              onChanged: (v) {
                setState(() {
                  active = v;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Export PDF Report"),
            )
          ],
        ),
      ),
    );
  }
}
