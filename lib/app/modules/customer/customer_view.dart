import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'customer_controller.dart';
import '../../data/models/transaction_model.dart';

class CustomerView extends StatelessWidget {
  final controller = Get.put(CustomerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Master Customer")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        if (controller.customerList.isEmpty) {
          return Center(child: Text("Belum ada data customer"));
        }

        return ListView.builder(
          padding: EdgeInsets.all(8),
          itemCount: controller.customerList.length,
          itemBuilder: (context, index) {
            final Customer customer = controller.customerList[index];
            return Card(
              elevation: 2,
              margin: EdgeInsets.symmetric(vertical: 5),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(customer.name![0].toUpperCase()),
                ),
                title: Text(customer.name ?? "-"),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("ID: ${customer.custID}"),
                    Text(customer.address ?? "-"),
                    Text(
                      customer.phoneNo ?? "-",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    Get.defaultDialog(
                      title: "Hapus Customer",
                      middleText:
                          "Apakah Anda yakin ingin menghapus ${customer.name}?",
                      textCancel: "Batal",
                      textConfirm: "Hapus",
                      confirmTextColor: Colors.white,
                      onConfirm: () {
                        controller.deleteCustomer(customer.custID!);
                        Get.back();
                      },
                    );
                  },
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => _showAddCustomerDialog(context),
      ),
    );
  }

  void _showAddCustomerDialog(BuildContext context) {
    final TextEditingController idC = TextEditingController();
    final TextEditingController nameC = TextEditingController();
    final TextEditingController addressC = TextEditingController();
    final TextEditingController phoneC = TextEditingController();

    Get.defaultDialog(
      title: "Tambah Customer Baru",
      content: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: idC,
              decoration: InputDecoration(
                labelText: "Customer ID (Unik)",
                hintText: "Misal: 00A01090099",
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: nameC,
              decoration: InputDecoration(labelText: "Nama Customer"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: addressC,
              decoration: InputDecoration(labelText: "Alamat"),
            ),
            SizedBox(height: 10),
            TextField(
              controller: phoneC,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: "No Telepon"),
            ),
          ],
        ),
      ),
      textConfirm: "SIMPAN",
      confirmTextColor: Colors.white,
      textCancel: "Batal",
      onConfirm: () {
        if (idC.text.isEmpty || nameC.text.isEmpty) {
          Get.snackbar(
            "Error",
            "ID dan Nama wajib diisi",
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
          );
          return;
        }

        controller.addCustomer(
          idC.text,
          nameC.text,
          addressC.text,
          phoneC.text,
        );
      },
    );
  }
}
