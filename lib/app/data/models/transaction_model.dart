class Customer {
  String? custID;
  String? name;
  String? address;
  String? branchCode;
  String? phoneNo;

  Customer({
    this.custID,
    this.name,
    this.address,
    this.branchCode,
    this.phoneNo,
  });

  factory Customer.fromJson(Map<String, dynamic> json) {
    return Customer(
      custID: json['CustID'],
      name: json['Name'],
      address: json['Address'],
      branchCode: json['BranchCode'],
      phoneNo: json['PhoneNo'],
    );
  }
}

class TransactionHeader {
  String? tthNo;
  String? ttoTtpNo;
  String? shopName;
  List<String>? prizes;

  TransactionHeader({this.tthNo, this.ttoTtpNo, this.shopName, this.prizes});

  factory TransactionHeader.fromJson(Map<String, dynamic> json) {
    return TransactionHeader(
      tthNo: json['tth_no'],
      ttoTtpNo: json['ttottp_no'],
      shopName: json['shop_name'],
      prizes: json['prizes'] != null ? List<String>.from(json['prizes']) : [],
    );
  }
}

class TransactionDetail {
  int? id;
  String? ttoTtpNo;
  String? jenis;
  int? qty;
  String? unit;

  TransactionDetail({this.id, this.ttoTtpNo, this.jenis, this.qty, this.unit});

  factory TransactionDetail.fromJson(Map<String, dynamic> json) {
    return TransactionDetail(
      id: json['ID'],
      ttoTtpNo: json['TTOTTPNo'],
      jenis: json['Jenis'],
      qty: int.tryParse(json['Qty'].toString()),
      unit: json['Unit'],
    );
  }
}
