import 'package:get/get.dart';
import 'package:kissable_userapp/controller/agreement_waiver_view/agreement_waiver_view_controller.dart';
import 'package:kissable_userapp/src/utils/stripe_payment_services.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AgreementWaiverViewController()); // register first
    Get.put(StripePaymentService());          // then register
  }
}

