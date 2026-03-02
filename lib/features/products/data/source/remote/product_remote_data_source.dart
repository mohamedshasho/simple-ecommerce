import '../../../../../core/services/api_service.dart';
import '../../../../../core/shared_model/result.dart';
import '../../models/product_model.dart';

abstract interface class ProductRemoteDataSource {
  Future<Result<List<ProductModel>>> getProducts();

  Future<Result<ProductModel>> getProduct(int id);

  Future<Result<List<String>>> getCategories();

  Future<Result<ProductModel>> addProduct(Map<String, dynamic> body);
}

final class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  const ProductRemoteDataSourceImpl(this._api);

  final ApiService _api;

  @override
  Future<Result<List<ProductModel>>> getProducts() {
    return _api.get(
      endpoint: '/products',
      fromJson: (json) =>
          (json! as List).map((e) => ProductModel.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  @override
  Future<Result<ProductModel>> getProduct(int id) {
    return _api.get(
      endpoint: '/products/$id',
      fromJson: (json) => ProductModel.fromJson(json! as Map<String, dynamic>),
    );
  }

  @override
  Future<Result<List<String>>> getCategories() {
    return _api.get(
      endpoint: '/products/categories',
      fromJson: (json) => (json! as List).map((e) => e as String).toList(),
    );
  }

  @override
  Future<Result<ProductModel>> addProduct(Map<String, dynamic> body) {
    return _api.post(
      endpoint: '/products',
      fromJson: (json) => ProductModel.fromJson(json! as Map<String, dynamic>),
      body: body,
    );
  }
}
