class OrderDetailsModel {
  int? id;
  String? orderCode;
  String? orderDate;
  String? status;
  String? name;
  String? address;
  String? governorate;
  String? subTotal;
  String? discount;
  String? total;
  List<OrderProductModel> products = [];

  OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    orderCode = json["order_code"]?.toString();
    orderDate = json["order_date"]?.toString();
    status = json["status"]?.toString();
    name = json["name"]?.toString();
    address = json["address"]?.toString();
    governorate = json["governorate"]?.toString();
    subTotal = json["sub_total"]?.toString();
    discount = json["discount"]?.toString();
    total = json["total"]?.toString();
    for (var item in json["order_products"] ?? []) {
      products.add(OrderProductModel.fromJson(item));
    }
  }
}

class OrderProductModel {
  int? productId;
  String? name;
  int? quantity;
  String? total;
  // Server issue: no image / category
  String? image;
  String? category;

  OrderProductModel.fromJson(Map<String, dynamic> json) {
    productId = json["product_id"];
    name = json["product_name"]?.toString();
    quantity = json["order_product_quantity"];
    total = json["product_total"]?.toString();
  }
}
