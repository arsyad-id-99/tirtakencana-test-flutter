// lib/app/modules/add_tth/add_tth_view.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'add_tth_controller.dart';
import '../../data/models/transaction_model.dart';

class AddTthView extends StatelessWidget {
  final controller = Get.put(AddTthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Buat TTH Baru")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Header Form ---
              TextField(
                controller: controller.tthNoC,
                decoration: InputDecoration(labelText: "No TTH"),
              ),
              TextField(
                controller: controller.ttoTtpNoC,
                decoration: InputDecoration(labelText: "No TTOTTP"),
              ),
              TextField(
                controller: controller.salesIdC,
                decoration: InputDecoration(labelText: "Sales ID"),
              ),
              SizedBox(height: 10),
              Obx(
                () => DropdownButton<String>(
                  isExpanded: true,
                  hint: Text("Pilih Customer"),
                  value: controller.selectedCustId.value == ""
                      ? null
                      : controller.selectedCustId.value,
                  items: controller.customerList.map((Customer c) {
                    return DropdownMenuItem(
                      value: c.custID,
                      child: Text(c.name!),
                    );
                  }).toList(),
                  onChanged: (val) => controller.selectedCustId.value = val!,
                ),
              ),
              Divider(thickness: 2, height: 30),

              // --- Detail Items (Dynamic) ---
              Text(
                "Detail Hadiah",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Obx(
                () => ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: controller.details.length,
                  itemBuilder: (ctx, i) {
                    return Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            initialValue: controller.details[i]['Jenis'],
                            decoration: InputDecoration(
                              labelText: "Jenis (Emas/Voucher)",
                            ),
                            onChanged: (val) =>
                                controller.details[i]['Jenis'] = val,
                          ),
                        ),
                        SizedBox(width: 10),
                        Container(
                          width: 60,
                          child: TextFormField(
                            initialValue: controller.details[i]['Qty']
                                .toString(),
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(labelText: "Qty"),
                            onChanged: (val) => controller.details[i]['Qty'] =
                                int.tryParse(val) ?? 1,
                          ),
                        ),
                        IconButton(
                          icon: Icon(Icons.remove_circle, color: Colors.red),
                          onPressed: () => controller.removeDetailRow(i),
                        ),
                      ],
                    );
                  },
                ),
              ),
              TextButton.icon(
                icon: Icon(Icons.add),
                label: Text("Tambah Baris Hadiah"),
                onPressed: () => controller.addDetailRow(),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => controller.submit(),
                  child: Text("SIMPAN TRANSAKSI"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
