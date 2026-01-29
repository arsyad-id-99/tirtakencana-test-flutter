import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/transaction_model.dart';
import '../../data/services/api_service.dart';

class DetailTthController extends GetxController {
  final String ttoTtpNo;
  DetailTthController(this.ttoTtpNo);

  var isLoading = true.obs;
  var details = <TransactionDetail>[].obs;
  final ApiService api = ApiService();

  @override
  void onInit() {
    fetchDetails();
    super.onInit();
  }

  void fetchDetails() async {
    isLoading(true);
    var response = await api.getTransactionDetail(ttoTtpNo);
    if (response.statusCode == 200) {
      var data = response.body as List;
      details.value = data.map((e) => TransactionDetail.fromJson(e)).toList();
    }
    isLoading(false);
  }

  void editDetail(int id, String oldJenis, int oldQty) {
    final jenisC = TextEditingController(text: oldJenis);
    final qtyC = TextEditingController(text: oldQty.toString());

    Get.defaultDialog(
      title: "Edit Hadiah",
      content: Column(
        children: [
          TextField(
            controller: jenisC,
            decoration: InputDecoration(labelText: "Jenis (Emas/Voucher)"),
          ),
          TextField(
            controller: qtyC,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: "Qty"),
          ),
        ],
      ),
      textConfirm: "Simpan",
      onConfirm: () async {
        var response = await api.updateDetailItem(id, {
          "Jenis": jenisC.text,
          "Qty": int.parse(qtyC.text),
        });
        if (response.statusCode == 200) {
          Get.back();
          fetchDetails(); // Refresh list
          Get.snackbar("Sukses", "Data diupdate");
        }
      },
    );
  }
}
