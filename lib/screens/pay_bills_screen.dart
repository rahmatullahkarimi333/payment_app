import 'package:flutter/material.dart';

class PayBillsScreen extends StatefulWidget {
  const PayBillsScreen({super.key});

  @override
  State<PayBillsScreen> createState() => _PayBillsScreenState();
}

class _PayBillsScreenState extends State<PayBillsScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedBill;
  final _amountController = TextEditingController();

  final List<Map<String, String>> bills = [
    {'name': 'Electricity', 'amount': '\$45.50'},
    {'name': 'Internet', 'amount': '\$60.00'},
    {'name': 'Water', 'amount': '\$32.75'},
    {'name': 'Gas', 'amount': '\$55.00'},
  ];

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _payBill() {
    if (_formKey.currentState?.validate() != true) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Bill payment of \$${_amountController.text} for $_selectedBill processed successfully',
        ),
      ),
    );

    _formKey.currentState?.reset();
    _selectedBill = null;
    _amountController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pay Bills')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Select a bill to pay',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                ...bills.map((bill) {
                  final isSelected = _selectedBill == bill['name'];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    color: isSelected ? Colors.blue.shade50 : null,
                    child: ListTile(
                      title: Text(bill['name']!),
                      subtitle: Text('Amount: ${bill['amount']}'),
                      onTap: () {
                        setState(() {
                          _selectedBill = bill['name'];
                          _amountController.text = bill['amount']!
                              .replaceAll('\$', '')
                              .trim();
                        });
                      },
                      trailing: isSelected
                          ? const Icon(Icons.check_circle, color: Colors.blue)
                          : const Icon(Icons.circle_outlined),
                    ),
                  );
                }),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _amountController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Amount',
                    prefixText: '\$ ',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter an amount';
                    }
                    if (double.tryParse(value) == null) {
                      return 'Please enter a valid amount';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _payBill,
                  child: const Text('Pay Bill'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
