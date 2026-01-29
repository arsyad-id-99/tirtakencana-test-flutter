import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/models/transaction_model.dart';
import '../../data/services/api_service.dart';

class HomeController extends GetxController {
  var isLoading = true.obs;
  var tthList = <TransactionHeader>[].obs;
  final ApiService api = ApiService();

  @override
  void onInit() {
    fetchTth();
    super.onInit();
  }

  void fetchTth() async {
    isLoading(true);
    var response = await api.getTransactions();
    debugPrint(response.statusCode.toString());
    if (response.statusCode == 200) {
      var data = response.body as List;
      tthList.value = data.map((e) => TransactionHeader.fromJson(e)).toList();
    }
    isLoading(false);
  }

  void deleteTth(String ttoTtpNo) async {
    await api.deleteTransaction(ttoTtpNo);
    fetchTth();
  }
}
