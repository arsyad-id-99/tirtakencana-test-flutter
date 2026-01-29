import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/transaction_model.dart';
import '../../data/services/api_service.dart';

class AddTthController extends GetxController {
  final ApiService api = ApiService();

  final tthNoC = TextEditingController();
  final ttoTtpNoC = TextEditingController();
  final salesIdC = TextEditingController();
  var selectedCustId = "".obs;

  var customerList = <Customer>[].obs;

  var details = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    loadCustomers();
    addDetailRow();
    super.onInit();
  }

  void loadCustomers() async {
    var response = await api.getCustomers();
    if (response.statusCode == 200) {
      var data = response.body as List;
      customerList.value = data.map((e) => Customer.fromJson(e)).toList();
    }
  }

  void addDetailRow() {
    details.add({"Jenis": "Emas 1 Gr", "Qty": 1});
  }

  void removeDetailRow(int index) {
    if (details.length > 1) details.removeAt(index);
  }

  void submit() async {
    if (selectedCustId.value == "" || tthNoC.text.isEmpty) {
      Get.snackbar("Error", "Lengkapi Data");
      return;
    }

    var payload = {
      "TTHNo": tthNoC.text,
      "TTOTTPNo": ttoTtpNoC.text,
      "CustID": selectedCustId.value,
      "SalesID": salesIdC.text,
      "details": details.toList(),
    };

    var response = await api.addTransaction(payload);
    if (response.statusCode == 201) {
      Get.back(result: true);
      Get.snackbar("Sukses", "TTH Berhasil dibuat");
    } else {
      Get.snackbar("Gagal", response.body['message'] ?? "Error");
    }
  }
}
