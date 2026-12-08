/*
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:kissable/resources/AppColors.dart';
import 'package:kissable/view/HomeScreen/Submodules/ViewDetail/DetailsView/DetailsView.dart';

import '../../../res/components/InfoRow.dart';
import '../../../resources/icons.dart';
import 'RequestViewController.dart';

class Request extends StatelessWidget {
  final bool isCompleted;

  const Request({super.key, required this.isCompleted});

  @override
  Widget build(BuildContext context) {
    final change_password = Get.put(RquestViewController());
    final dataList = isCompleted
        ? change_password.dummyRequestsCompleted
        : change_password.dummyRequests;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: dataList.length,
              separatorBuilder: (context, index) => Container(
                height: 6.h,
                width: double.infinity,
                color: AppColors.grey200,
              ),
              itemBuilder: (context, index) {
                final item = dataList[index];
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 67.h,
                        width: 67.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          gradient: LinearGradient(
                            colors: [Color(0xFFEBEBEB), Color(0xFFFFDFED)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.asset(
                            AppIcons.appLogo,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 4.h),
                            InfoRowRequest(
                              label: "Order No",
                              value: item["orderNo"] ?? "",
                              show: isCompleted, // only show if completed
                            ),
                            InfoRowRequest(
                              label: "Location",
                              value: item["location"] ?? "",
                            ),
                            InfoRowRequest(
                              label: "Date & Time",
                              value: "${item["date"]},\n${item["time"]}",
                            ),
                            SizedBox(height: 12.h),
                            OutlinedButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => DetailsView(requestData: item),
                                  ),
                                );
                              },

                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.pink,
                                side: BorderSide(color: Colors.pink),
                                minimumSize: Size(120, 36),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                              child: Text("VIEW DETAILS"),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}



*/
