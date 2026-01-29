import 'package:get/get.dart';

class ApiService extends GetConnect {
  final String baseUrlApi = "http://10.0.2.2:8000/api";

  // --- Customer ---
  Future<Response> getCustomers() => get('$baseUrlApi/customers');
  Future<Response> addCustomer(Map data) => post('$baseUrlApi/customers', data);
  Future<Response> deleteCustomer(String id) =>
      delete('$baseUrlApi/customers/$id');

  // --- TTH ---
  Future<Response> getTransactions() => get('$baseUrlApi/tth');
  Future<Response> getTransactionDetail(String no) =>
      get('$baseUrlApi/tth/$no');
  Future<Response> addTransaction(Map data) => post('$baseUrlApi/tth', data);
  Future<Response> deleteTransaction(String no) =>
      delete('$baseUrlApi/tth/$no');

  // --- Detail Item Update ---
  Future<Response> updateDetailItem(int id, Map data) =>
      put('$baseUrlApi/tth-detail/$id', data);
}
