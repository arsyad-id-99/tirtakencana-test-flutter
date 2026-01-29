// lib/app/modules/home/home_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';
import '../add_tth/add_tth_view.dart';
import '../detail_tth/detail_tth_view.dart';
import '../customer/customer_view.dart';

class HomeView extends StatelessWidget {
  final controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar TTH"),
        actions: [
          IconButton(
            icon: Icon(Icons.people),
            onPressed: () => Get.to(() => CustomerView()),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          itemCount: controller.tthList.length,
          itemBuilder: (ctx, i) {
            var item = controller.tthList[i];
            return Card(
              child: ListTile(
                title: Text("${item.shopName} (${item.ttoTtpNo})"),
                subtitle: Text("Hadiah: ${item.prizes?.join(', ')}"),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => controller.deleteTth(item.ttoTtpNo!),
                ),
                onTap: () =>
                    Get.to(() => DetailTthView(ttoTtpNo: item.ttoTtpNo!)),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          var result = await Get.to(() => AddTthView());
          if (result == true) controller.fetchTth();
        },
      ),
    );
  }
}
