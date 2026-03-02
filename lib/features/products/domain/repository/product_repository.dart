import '../../../../core/shared_model/result.dart';
import '../entities/product_entity.dart';
import '../entities/product_item_entity.dart';

abstract interface class ProductRepository {
  Future<Result<List<ProductItemEntity>>> getProducts();

  Future<Result<ProductEntity>> getProduct(int id);

  Future<Result<List<String>>> getCategories();

  Future<Result<ProductEntity>> addProduct({
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
  });
}
