import 'package:equatable/equatable.dart';

final class CartResponseModel extends Equatable {
  const CartResponseModel({
    required this.id,
    required this.userId,
    required this.date,
    required this.products,
  });

  factory CartResponseModel.fromJson(Map<String, dynamic> json) {
    return CartResponseModel(
      id: json['id'] as int,
      userId: json['userId'] as int,
      date: json['date'] as String,
      products: (json['products'] as List)
          .map((e) => CartProductResponse.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  final int id;
  final int userId;
  final String date;
  final List<CartProductResponse> products;

  Map<String, dynamic> toJson() => {
    'userId': userId,
    'date': date,
    'products': products.map((e) => e.toJson()).toList(),
  };

  @override
  List<Object?> get props => [id, userId, date, products];
}

final class CartProductResponse extends Equatable {
  const CartProductResponse({
    required this.productId,
    required this.quantity,
  });

  factory CartProductResponse.fromJson(Map<String, dynamic> json) {
    return CartProductResponse(
      productId: json['productId'] as int,
      quantity: json['quantity'] as int,
    );
  }

  final int productId;
  final int quantity;

  Map<String, dynamic> toJson() => {
    'productId': productId,
    'quantity': quantity,
  };

  @override
  List<Object?> get props => [productId, quantity];
}
