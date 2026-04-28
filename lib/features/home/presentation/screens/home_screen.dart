import 'package:flutter/material.dart';
import 'package:flutter_stripe_payment_app/features/stripe_payment/payment_manager.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int price = 1000;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('price is $price'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                PaymentManager.payment(price, 'USD');
              },
              child: const Text('Pay'),
            ),
          ],
        ),
      ),
    );
  }
}
