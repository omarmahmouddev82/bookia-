class OrderModel {
  int? id;
  String? orderCode;
  String? orderDate;
  String? status;
  String? total;

  OrderModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    orderCode = json["order_code"]?.toString();
    orderDate = json["order_date"]?.toString();
    status = json["status"]?.toString();
    total = json["total"]?.toString();
  }
}
