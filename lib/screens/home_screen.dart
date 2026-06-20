import 'package:flutter/material.dart';
import 'package:payment_app/screens/pay_bills_screen.dart';
import 'package:payment_app/screens/receive_money_screen.dart';
import 'package:payment_app/screens/send_money_screen.dart';
import 'package:payment_app/screens/transaction_screen.dart';
import 'package:payment_app/widgets/action_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(title: const Text("SmartPay"), centerTitle: true),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Available Balance",
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "\$5,250.00",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ActionButton(
                    icon: Icons.send,
                    title: "Send",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SendMoneyScreen(),
                        ),
                      );
                    },
                  ),
                  ActionButton(
                    icon: Icons.download,
                    title: "Receive",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ReceiveMoneyScreen(),
                        ),
                      );
                    },
                  ),
                  ActionButton(
                    icon: Icons.receipt,
                    title: "Bills",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const PayBillsScreen(),
                        ),
                      );
                    },
                  ),
                  ActionButton(
                    icon: Icons.history,
                    title: "History",
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const TransactionScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const ListTile(
              leading: CircleAvatar(child: Icon(Icons.person)),
              title: Text("Ahmad"),
              subtitle: Text("Sent Money"),
              trailing: Text("- \$50"),
            ),
            const ListTile(
              leading: CircleAvatar(child: Icon(Icons.person)),
              title: Text("Ali"),
              subtitle: Text("Received Money"),
              trailing: Text("+ \$120"),
            ),
          ],
        ),
      ),
    );
  }
}
