class RequestModel {
  final String id;
  final double productPrice;
  final double productQuantity;
  final String productName;
  final String categoryName;
  final String? companyId;
  final String? companyName;
  final String userName;
  final String userId;
  final String status;
  final bool isComplete;

  RequestModel({
    required this.id,
    required this.userName,
    required this.productPrice,
    required this.productQuantity,
    required this.productName,
    required this.categoryName,
    this.companyId,
    this.companyName,
    required this.status,
    required this.userId,
    required this.isComplete,
  });

  factory RequestModel.fromJson(Map<String, dynamic> json) {
    return RequestModel(
      id: json['id'],
      userName: json['user_name'],
      productPrice: (json['product_price']).toDouble(),
      productQuantity: (json['product_quantity']).toDouble(),
      productName: json['product_name'],
      categoryName: json['category_name'],
      companyId: json['company_id'],
      companyName: json['company_name'],
      userId: json['user_id'],
      status: json['status'],
      isComplete: json['complete_request'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'product_price': productPrice,
        'product_quantity': productQuantity,
        'product_name': productName,
        'category_name': categoryName,
        'company_id': companyId,
        'company_name': companyName,
        'user_name': userName,
        'user_id': userId,
        'status': status,
        'complete_request': isComplete,
      };

  @override
  String toString() {
    return '$id $productPrice $productQuantity $productName $categoryName $companyId $companyName $userId $status $userName $isComplete';
  }
}