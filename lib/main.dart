import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_stripe_payment_app/features/stripe_payment/keys.dart';
import 'package:flutter_stripe_payment_app/stripe_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
 Stripe.publishableKey = Apikeys.stripePublishableKey;
  runApp(const StripeApp());
}
