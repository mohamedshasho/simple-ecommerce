import 'package:get_it/get_it.dart';

import '../../features/base/presentation/cubit/base_cubit.dart';
import '../../features/cart/data/repository/cart_repository_impl.dart';
import '../../features/cart/domain/repository/cart_repository.dart';
import '../../features/cart/presentation/bloc/cart_bloc.dart';
import '../../features/products/data/repository/product_repository_impl.dart';
import '../../features/products/data/source/remote/product_remote_data_source.dart';
import '../../features/products/domain/repository/product_repository.dart';
import '../../features/products/presentation/add_product/cubit/add_product_cubit.dart';
import '../../features/products/presentation/product_details/cubit/product_details_cubit.dart';
import '../../features/products/presentation/products/cubit/products_cubit.dart';
import '../services/api_service.dart';

part 'dependency_injection.dart';
