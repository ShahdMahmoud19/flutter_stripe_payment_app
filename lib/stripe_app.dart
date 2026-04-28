import 'package:flutter/material.dart';
import 'package:flutter_stripe_payment_app/features/home/presentation/screens/home_screen.dart';

class StripeApp extends StatelessWidget {
  const StripeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Stripe App',
      home: HomeScreen(),
    );
  }
}
