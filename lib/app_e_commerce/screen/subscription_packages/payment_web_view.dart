import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/screen/my_subscription/my_subscription_screen.dart';
import 'package:webview_flutter/webview_flutter.dart';

// class PaymentWebView extends StatefulWidget {
//   final String url;
//
//   const PaymentWebView({Key? key, required this.url}) : super(key: key);
//
//   @override
//   State<PaymentWebView> createState() => _PaymentWebViewState();
// }
//
// class _PaymentWebViewState extends State<PaymentWebView> {
//   late final WebViewController controller;
//
//   @override
//   void initState() {
//     super.initState();
//     controller = WebViewController()
//       ..setJavaScriptMode(JavaScriptMode.unrestricted)
//       ..setNavigationDelegate(
//         NavigationDelegate(
//           onPageStarted: (String url) {
//             debugPrint('Page started loading: $url');
//           },
//           onPageFinished: (String url) {
//             debugPrint('Page finished loading: $url');
//           },
//           onWebResourceError: (WebResourceError error) {
//             debugPrint('Page resource error: ${error.description}');
//           },
//           onNavigationRequest: (NavigationRequest request) {
//             // Handle navigation, e.g., detect payment success/cancel URLs
//             if (request.url.contains('payment-success')) {
//               Navigator.pop(context, 'success');
//               return NavigationDecision.prevent;
//             }
//             return NavigationDecision.navigate;
//           },
//         ),
//       )
//       ..loadRequest(Uri.parse(widget.url));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Payment'),
//         leading: IconButton(
//           icon: const Icon(Icons.close),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: WebViewWidget(controller: controller),
//     );
//   }
// }



class PaymentWebView extends StatefulWidget {
  final String url;

  const PaymentWebView({super.key, required this.url});

  @override
  State<PaymentWebView> createState() => _PaymentWebViewState();
}

class _PaymentWebViewState extends State<PaymentWebView> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            debugPrint('Page started loading: $url');
          },
          onPageFinished: (String url) {
            debugPrint('Page finished loading: $url');
          },
          onWebResourceError: (WebResourceError error) {
            debugPrint('Page resource error: ${error.description}');
          },
          onNavigationRequest: (NavigationRequest request) {
            debugPrint('Navigation request: ${request.url}');

            // Handle your custom deep link
            if (request.url.contains('kissable://stripe-onboarding-success')) {
              _handlePaymentSuccess();
              return NavigationDecision.prevent;
            }

            // Handle payment success URL
            if (request.url.contains('payment-success')) {
              _handlePaymentSuccess();
              return NavigationDecision.prevent;
            }

            // Handle payment cancellation
            if (request.url.contains('payment-cancel') ||
                request.url.contains('kissable://stripe-onboarding-cancel')) {
              _handlePaymentCancel();
              return NavigationDecision.prevent;
            }

            return NavigationDecision.navigate;
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.url));
  }

  void _handlePaymentSuccess() {
    debugPrint('Payment successful, redirecting to homepage');

    // Option 1: Pop until root (homepage)
    Get.to(()=>MySubscriptionScreen());

    // Option 2: Pop and return success status
    // Navigator.pop(context, 'success');

    // Option 3: Navigate to a specific named route
    // Navigator.of(context).pushNamedAndRemoveUntil('/home', (route) => false);

    // Show success message (optional)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Payment successful!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _handlePaymentCancel() {
    debugPrint('Payment cancelled');
    Navigator.pop(context, 'cancel');

    // Show cancellation message (optional)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Payment cancelled'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment',style: TextStyle(color: Colors.white),),
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: WebViewWidget(controller: controller),
    );
  }
}