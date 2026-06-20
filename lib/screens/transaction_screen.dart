import 'package:flutter/material.dart';

class TransactionScreen extends StatelessWidget {
  const TransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Transactions")),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.arrow_upward, color: Colors.red),
            title: Text("Sent to Ali"),
            subtitle: Text("Today"),
            trailing: Text("- \$50"),
          ),
          ListTile(
            leading: Icon(Icons.arrow_downward, color: Colors.green),
            title: Text("Received from Ahmad"),
            subtitle: Text("Yesterday"),
            trailing: Text("+ \$120"),
          ),
        ],
      ),
    );
  }
}
