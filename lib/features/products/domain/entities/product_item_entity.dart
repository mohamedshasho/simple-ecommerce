import 'package:equatable/equatable.dart';

final class ProductItemEntity extends Equatable {
  const ProductItemEntity({
    required this.id,
    required this.title,
    required this.price,
    this.description,
    required this.image,
    required this.rating,
  });

  final int id;
  final String title;
  final double price;
  final String? description;
  final String image;
  final double rating;

  @override
  List<Object?> get props => [
    id,
    title,
    price,
    description,
    image,
    rating,
  ];
}
