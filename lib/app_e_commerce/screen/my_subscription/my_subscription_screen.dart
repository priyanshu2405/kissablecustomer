import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:kissable_userapp/app_e_commerce/controller/my_subscription/my_subscription_controller.dart';
import 'package:kissable_userapp/app_e_commerce/model/subscription_list_model.dart';
import 'package:kissable_userapp/core/src/extension/context_extension.dart';
import 'package:kissable_userapp/packages/components/drawer_view.dart';
import 'package:kissable_userapp/packages/components/text.dart';
import 'package:kissable_userapp/src/l10n/generated/l10n.dart';
import 'package:intl/intl.dart';

class MySubscriptionScreen extends StatefulWidget {
  const MySubscriptionScreen({super.key});

  @override
  State<MySubscriptionScreen> createState() => _MySubscriptionScreenState();
}

class _MySubscriptionScreenState extends State<MySubscriptionScreen> {
  // List<Map<String, dynamic>> subscriptions = [];


  final MySubscriptionController mySubscriptionController = Get.put(MySubscriptionController());
  @override
  void initState() {
    super.initState();
    mySubscriptionController.subscriptionList();
  }

  Future<void> _loadSubscriptions() async {

  await  mySubscriptionController.subscriptionList();
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null) return 'N/A';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('MMM dd, yyyy').format(date);
    } catch (e) {
      return 'N/A';
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'paid':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerView(),
      appBar: AppBar(
        title: CommonText.regular(
          S.current.my_subscription,
          size: 16,
          color: context.colorScheme.secondary,
        ),
      ),
      body: Obx(() {
        return mySubscriptionController.isSubscriptionList.value
            ? const Center(child: CircularProgressIndicator())
            : (mySubscriptionController.getSubscriptionListModel.value.data?.isEmpty ?? false)
            ? Center(
          child: CommonText.regular(
            'No subscriptions found',
            size: 16,
            color: Colors.grey,
          ),
        )
            : RefreshIndicator(
          onRefresh: _loadSubscriptions,
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: mySubscriptionController.getSubscriptionListModel.value.data?.length ?? 0,
            itemBuilder: (context, index) {
              final sub = mySubscriptionController.getSubscriptionListModel.value.data?[index];
              if (sub == null) return const SizedBox.shrink();
              return _buildSubscriptionCard(sub);
            },
          ),
        );
      },),
    );
  }

  Widget _buildSubscriptionCard(SubscriptionData subscription) {
    final planName = subscription.package?.name??'';
    final status = subscription.status ?? '';
    final price = subscription.price ?? '';
    final startDate = _formatDate("${subscription.planStartDate??""}");
    final endDate = _formatDate("${subscription.planEndDate??""}");

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Plan Name and Status Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: CommonText.medium(
                    planName,
                    size: 16,
                    color: context.colorScheme.onSurface,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _getStatusColor(status),
                      width: 1,
                    ),
                  ),
                  child: CommonText.medium(
                    status.toUpperCase(),
                    size: 12,
                    color: _getStatusColor(status),
                  ),
                ),
              ],
            ),

            // Price
            Row(
              children: [
                CommonText.regular(
                  'Price : ',
                  size: 14,
                  color: context.colorScheme.onSurface,
                ),
                // Gap(5),
                CommonText.semiBold(
                  '\$$price',
                  size: 15,
                  color: context.colorScheme.onSurface,
                ),
              ],
            ),


            // Start Date
            Row(
              children: [
                CommonText.regular(
                  'Start Date : ',
                  size: 14,
                  color: context.colorScheme.onSurface,
                ),
                CommonText.regular(
                  startDate,
                  size: 14,
                  color: context.colorScheme.onSurface,
                ),
              ],
            ),
            // const SizedBox(height: 8),

            // End Date
            Row(
              children: [
                CommonText.regular(
                  'End Date : ',
                  size: 14,
                  color: context.colorScheme.onSurface,
                ),
                CommonText.regular(
                  endDate,
                  size: 14,
                  color: context.colorScheme.onSurface,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}