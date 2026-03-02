import '../../../../core/shared_model/result.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/entities/product_item_entity.dart';
import '../../domain/mappers/product_mapper.dart';
import '../../domain/repository/product_repository.dart';
import '../source/remote/product_remote_data_source.dart';

final class ProductRepositoryImpl implements ProductRepository {
  const ProductRepositoryImpl(this._remoteDataSource);

  final ProductRemoteDataSource _remoteDataSource;

  @override
  Future<Result<List<ProductItemEntity>>> getProducts() async {
    final result = await _remoteDataSource.getProducts();

    return result.fold(
      onSuccess: (data) => Result.success(data.toItemEntityList),
      onFailure: (error) => Result.failure(message: error.message, code: error.code),
    );
  }

  @override
  Future<Result<ProductEntity>> getProduct(int id) async {
    final result = await _remoteDataSource.getProduct(id);
    return result.fold(
      onSuccess: (product) => Result.success(product.toEntity),
      onFailure: (error) => Result.failure(message: error.message, code: error.code),
    );
  }

  @override
  Future<Result<List<String>>> getCategories() async {
    return _remoteDataSource.getCategories();
  }

  @override
  Future<Result<ProductEntity>> addProduct({
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
  }) async {
    final result = await _remoteDataSource.addProduct({
      'title': title,
      'price': price,
      'description': description,
      'category': category,
      'image': image,
    });
    return result.fold(
      onSuccess: (product) => Result.success(product.toEntity),
      onFailure: (error) => Result.failure(message: error.message, code: error.code),
    );
  }

}
