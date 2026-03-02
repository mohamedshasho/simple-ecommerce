import '../../data/models/product_model.dart';
import '../entities/product_entity.dart';
import '../entities/product_item_entity.dart';

extension ProductMapper on ProductModel {
  ProductEntity get toEntity => ProductEntity(
    id: id,
    title: title,
    description: description,
    price: price,
    image: image,
    category: category,
    ratingRate: ratingRate,
    ratingCount: ratingCount,
  );
}

extension ProductEntityList on List<ProductModel> {
  List<ProductEntity> get toEntityList => map(
    (e) => ProductEntity(
      id: e.id,
      title: e.title,
      description: e.description,
      price: e.price,
      image: e.image,
      category: e.category,
      ratingRate: e.ratingRate,
      ratingCount: e.ratingCount,
    ),
  ).toList();
}

extension ProductItemMapper on ProductModel {
  ProductItemEntity get toItemEntity => ProductItemEntity(
    id: id,
    title: title,
    description: description,
    price: price,
    image: image,
    rating: ratingRate,
  );
}

extension ProductItemEntityList on List<ProductModel> {
  List<ProductItemEntity> get toItemEntityList => map((e) => e.toItemEntity).toList();
}
