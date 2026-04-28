import 'dart:developer' show log;

import 'package:dio/dio.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:flutter_stripe_payment_app/features/stripe_payment/keys.dart';

abstract class PaymentManager {
  static Future payment(int amount, String currency) async {
    try {
      final clientSecret = await getClientSecret((amount*100).toString(), currency);
        await initPaymentSheet(clientSecret);
        await Stripe.instance.presentPaymentSheet();
      
      
    } catch (e) {
    log('Error occurred while processing payment: $e');
    }
  }
  
  static Future initPaymentSheet(String clientSecret) async {
      try {
        // Initialize the payment sheet with the client secret
        await Stripe.instance.initPaymentSheet(
          paymentSheetParameters: SetupPaymentSheetParameters(
            paymentIntentClientSecret: clientSecret,
            merchantDisplayName: 'Flutter Stripe Payment App',
          ),
        );
        await Stripe.instance.presentPaymentSheet();
      } catch (e) {
        log('Error initializing payment sheet: $e' );
      }

  }
  // Function to create a payment intent and retrieve the client secret
  static Future getClientSecret(String amount, String currency) async {
    Dio dio = Dio();
    try {
      final response = await dio.post(
        'https://api.stripe.com/v1/payment_intents',
        data: {'amount': amount, 'currency': currency},
        options: Options(
          headers: {
            'Authorization': 'Bearer ${Apikeys.stripeSecretKey}',
            'Content-Type': 'application/x-www-form-urlencoded',
          },
        ),
      );
      return response.data['client_secret'];
    } catch (e) {
      log('Error creating payment intent: $e' );
      return null;
    }
  }
}
