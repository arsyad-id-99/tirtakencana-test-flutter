// lib/app/modules/detail_tth/detail_tth_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'detail_tth_controller.dart';

class DetailTthView extends StatelessWidget {
  final String ttoTtpNo;
  DetailTthView({required this.ttoTtpNo});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(DetailTthController(ttoTtpNo), tag: ttoTtpNo);

    return Scaffold(
      appBar: AppBar(title: Text("Detail Transaksi: $ttoTtpNo")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: controller.details.length,
          itemBuilder: (ctx, i) {
            var item = controller.details[i];
            return Card(
              child: ListTile(
                leading: Icon(
                  item.jenis!.contains("Emas")
                      ? Icons.monetization_on
                      : Icons.card_giftcard,
                  color: Colors.amber,
                ),
                title: Text(item.jenis!),
                subtitle: Text("Jumlah: ${item.qty} ${item.unit}"),
                trailing: Icon(Icons.edit),
                onTap: () =>
                    controller.editDetail(item.id!, item.jenis!, item.qty!),
              ),
            );
          },
        );
      }),
    );
  }
}
