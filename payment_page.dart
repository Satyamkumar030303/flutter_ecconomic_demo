import 'package:flutter/material.dart';
import 'main.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Payment")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Select Payment Method",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ListTile(
              leading: const Icon(Icons.money),
              title: const Text("Cash on Delivery"),
              onTap: () {
                _success(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.account_balance),
              title: const Text("UPI"),
              onTap: () {
                _success(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.credit_card),
              title: const Text("Card"),
              onTap: () {
                _success(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _success(BuildContext context) {
    cartItems.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Payment Successful")),
    );
    Navigator.popUntil(context, (route) => route.isFirst);
  }
}
