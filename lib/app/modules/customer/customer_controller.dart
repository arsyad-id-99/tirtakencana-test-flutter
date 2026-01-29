import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/transaction_model.dart';
import '../../data/services/api_service.dart';

class CustomerController extends GetxController {
  var isLoading = true.obs;
  var customerList = <Customer>[].obs;
  final ApiService api = ApiService();

  @override
  void onInit() {
    fetchCustomers();
    super.onInit();
  }

  void fetchCustomers() async {
    isLoading(true);
    var response = await api.getCustomers();
    if (response.statusCode == 200) {
      var apiResult = response.body;
      var listData = apiResult['data'] as List;
      customerList.value = listData.map((e) => Customer.fromJson(e)).toList();
    }
    isLoading(false);
  }

  void addCustomer(String id, String name, String address, String phone) async {
    Get.dialog(
      Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    var data = {
      "CustID": id,
      "Name": name,
      "Address": address,
      "BranchCode": "00A",
      "PhoneNo": phone,
    };

    var response = await api.addCustomer(data);

    Get.back();

    if (response.statusCode == 201) {
      fetchCustomers();
      Get.back();
      Get.snackbar(
        "Sukses",
        response.body['message'] ?? "Customer berhasil disimpan",
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: EdgeInsets.all(10),
      );
    } else if (response.statusCode == 422) {
      var errors = response.body['errors'];
      String firstError = "Data tidak valid";

      if (errors != null && errors is Map && errors.isNotEmpty) {
        firstError = errors.values.first[0];
      }

      Get.snackbar(
        "Gagal",
        firstError,
        backgroundColor: Colors.orange,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: EdgeInsets.all(10),
      );
    } else {
      Get.snackbar(
        "Error",
        response.body['message'] ?? "Terjadi kesalahan server",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        margin: EdgeInsets.all(10),
      );
    }
  }

  void deleteCustomer(String id) async {
    await api.deleteCustomer(id);
    fetchCustomers();
  }
}
