// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:ecommerce/core/di/register_module.dart' as _i709;
import 'package:ecommerce/core/di/service_locator.dart' as _i1046;
import 'package:ecommerce/features/auth/data/data_sources/local/auth_local_data_sources.dart'
    as _i74;
import 'package:ecommerce/features/auth/data/data_sources/local/auth_shared_pref_data_source.dart'
    as _i287;
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_api_remote_data_source.dart'
    as _i407;
import 'package:ecommerce/features/auth/data/data_sources/remote/auth_remote_data_source.dart'
    as _i385;
import 'package:ecommerce/features/auth/data/repositories/auth_repositories.dart'
    as _i737;
import 'package:ecommerce/features/auth/domin/repositories/auth_repo_interface.dart'
    as _i929;
import 'package:ecommerce/features/auth/domin/use_cases/login.dart' as _i185;
import 'package:ecommerce/features/auth/domin/use_cases/register.dart' as _i798;
import 'package:ecommerce/features/auth/presentation/cubit/auth_cubit.dart'
    as _i350;
import 'package:ecommerce/features/cart/data/data_sources/remote/cart_api_remote_data_source.dart'
    as _i971;
import 'package:ecommerce/features/cart/data/data_sources/remote/cart_remote_data_source.dart'
    as _i328;
import 'package:ecommerce/features/cart/data/repositories/cart_repository_impl.dart'
    as _i222;
import 'package:ecommerce/features/cart/domain/repositories/cart_repository.dart'
    as _i487;
import 'package:ecommerce/features/cart/domain/use_cases/add_to_cart.dart'
    as _i804;
import 'package:ecommerce/features/cart/domain/use_cases/delete_from_cart.dart'
    as _i524;
import 'package:ecommerce/features/cart/domain/use_cases/get_cart.dart'
    as _i514;
import 'package:ecommerce/features/cart/domain/use_cases/update_product_quantity.dart'
    as _i686;
import 'package:ecommerce/features/cart/presentation/cubit/cart_cubit.dart'
    as _i769;
import 'package:ecommerce/features/home/data/data_sources/remote/home_api_remote_data_source.dart'
    as _i24;
import 'package:ecommerce/features/home/data/data_sources/remote/home_remote_data_source.dart'
    as _i329;
import 'package:ecommerce/features/home/data/repositories/category_repo_imple.dart'
    as _i984;
import 'package:ecommerce/features/home/domin/repositories/category_repo_inter.dart'
    as _i638;
import 'package:ecommerce/features/home/domin/use_cases/get_category.dart'
    as _i522;
import 'package:ecommerce/features/home/presentation/cubit/home_cubit.dart'
    as _i669;
import 'package:ecommerce/features/products/data/data_sources/remote/product_api_remote_data_source.dart'
    as _i586;
import 'package:ecommerce/features/products/data/data_sources/remote/product_remote_data_source.dart'
    as _i544;
import 'package:ecommerce/features/products/data/repositories/repo_product_impl.dart'
    as _i639;
import 'package:ecommerce/features/products/domin/repositories/repo_product_inter.dart'
    as _i68;
import 'package:ecommerce/features/products/domin/use_cases/products_use_case.dart'
    as _i485;
import 'package:ecommerce/features/products/presentation/cubit/product_cubit.dart'
    as _i320;
import 'package:ecommerce/features/profile/data/data_source/profile_api_data_source.dart'
    as _i783;
import 'package:ecommerce/features/profile/data/data_source/profile_remote_data_source.dart'
    as _i821;
import 'package:ecommerce/features/profile/data/repositories/profile_repository_impl.dart'
    as _i772;
import 'package:ecommerce/features/profile/domain/repositories/profile_repository.dart'
    as _i723;
import 'package:ecommerce/features/profile/domain/use_cases/get_profile.dart'
    as _i935;
import 'package:ecommerce/features/profile/domain/use_cases/update_profile.dart'
    as _i485;
import 'package:ecommerce/features/profile/presentation/cubit/profile_cubit.dart'
    as _i655;
import 'package:ecommerce/features/wishlist/data/data_source/wishlist_api_data_source.dart'
    as _i199;
import 'package:ecommerce/features/wishlist/data/data_source/wishlist_remote_data_source.dart'
    as _i497;
import 'package:ecommerce/features/wishlist/data/repositories/wishlist_repository_impl.dart'
    as _i133;
import 'package:ecommerce/features/wishlist/domain/repositories/wishlist_repository.dart'
    as _i1016;
import 'package:ecommerce/features/wishlist/domain/use_cases/add_to_wishlist.dart'
    as _i114;
import 'package:ecommerce/features/wishlist/domain/use_cases/get_wishlist.dart'
    as _i838;
import 'package:ecommerce/features/wishlist/domain/use_cases/remove_from_wishlist.dart'
    as _i649;
import 'package:ecommerce/features/wishlist/presentation/cubit/wishlist_cubit.dart'
    as _i141;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPref,
      preResolve: true,
    );
    gh.factory<_i1046.TestInjectable>(() => _i1046.TestInjectable());
    gh.singleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i544.ProductRemoteDataSource>(
      () => _i586.ProductApiRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.singleton<_i385.AuthRemoteDataSource>(
      () => _i407.AuthApiRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i497.WishlistRemoteDataSource>(
      () => _i199.WishlistApiDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i329.HomeRemoteDataSource>(
      () => _i24.HomeApiRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i821.ProfileRemoteDataSource>(
      () => _i783.ProfileApiDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i328.CartRemoteDataSource>(
      () => _i971.CartAPIRemoteDataSource(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i723.ProfileRepository>(
      () => _i772.ProfileRepositoryImpl(gh<_i821.ProfileRemoteDataSource>()),
    );
    gh.lazySingleton<_i68.RepoProductInter>(
      () => _i639.RepoProductImpl(gh<_i544.ProductRemoteDataSource>()),
    );
    gh.singleton<_i74.AuthLocalDataSources>(
      () => _i287.AuthSharedPrefDataSource(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i638.CategoryRepoInter>(
      () => _i984.CategoryRepoImple(gh<_i329.HomeRemoteDataSource>()),
    );
    gh.lazySingleton<_i522.GetCategory>(
      () => _i522.GetCategory(gh<_i638.CategoryRepoInter>()),
    );
    gh.lazySingleton<_i487.CartRepository>(
      () => _i222.CartRepositoryImpl(gh<_i328.CartRemoteDataSource>()),
    );
    gh.lazySingleton<_i1016.WishlistRepository>(
      () => _i133.WishlistRepositoryImpl(gh<_i497.WishlistRemoteDataSource>()),
    );
    gh.lazySingleton<_i485.ProductsUseCase>(
      () => _i485.ProductsUseCase(gh<_i68.RepoProductInter>()),
    );
    gh.singleton<_i929.AuthRepoInterface>(
      () => _i737.AuthRepositories(
        gh<_i385.AuthRemoteDataSource>(),
        gh<_i74.AuthLocalDataSources>(),
      ),
    );
    gh.factory<_i935.GetProfile>(
      () => _i935.GetProfile(gh<_i723.ProfileRepository>()),
    );
    gh.factory<_i485.UpdateProfile>(
      () => _i485.UpdateProfile(gh<_i723.ProfileRepository>()),
    );
    gh.factory<_i114.AddToWishlist>(
      () => _i114.AddToWishlist(gh<_i1016.WishlistRepository>()),
    );
    gh.factory<_i838.GetWishlist>(
      () => _i838.GetWishlist(gh<_i1016.WishlistRepository>()),
    );
    gh.factory<_i649.RemoveFromWishlist>(
      () => _i649.RemoveFromWishlist(gh<_i1016.WishlistRepository>()),
    );
    gh.lazySingleton<_i804.AddToCart>(
      () => _i804.AddToCart(gh<_i487.CartRepository>()),
    );
    gh.lazySingleton<_i524.DeleteFromCart>(
      () => _i524.DeleteFromCart(gh<_i487.CartRepository>()),
    );
    gh.lazySingleton<_i514.GetCart>(
      () => _i514.GetCart(gh<_i487.CartRepository>()),
    );
    gh.lazySingleton<_i686.UpdateProductQuantity>(
      () => _i686.UpdateProductQuantity(gh<_i487.CartRepository>()),
    );
    gh.lazySingleton<_i769.CartCubit>(
      () => _i769.CartCubit(
        gh<_i804.AddToCart>(),
        gh<_i514.GetCart>(),
        gh<_i686.UpdateProductQuantity>(),
        gh<_i524.DeleteFromCart>(),
      ),
    );
    gh.lazySingleton<_i669.HomeCubit>(
      () => _i669.HomeCubit(getCategory: gh<_i522.GetCategory>()),
    );
    gh.factory<_i320.ProductCubit>(
      () => _i320.ProductCubit(gh<_i485.ProductsUseCase>()),
    );
    gh.singleton<_i185.Login>(() => _i185.Login(gh<_i929.AuthRepoInterface>()));
    gh.singleton<_i798.Register>(
      () => _i798.Register(gh<_i929.AuthRepoInterface>()),
    );
    gh.lazySingleton<_i141.WishlistCubit>(
      () => _i141.WishlistCubit(
        gh<_i838.GetWishlist>(),
        gh<_i114.AddToWishlist>(),
        gh<_i649.RemoveFromWishlist>(),
      ),
    );
    gh.factory<_i655.ProfileCubit>(
      () =>
          _i655.ProfileCubit(gh<_i935.GetProfile>(), gh<_i485.UpdateProfile>()),
    );
    gh.singleton<_i350.AuthCubit>(
      () => _i350.AuthCubit(gh<_i185.Login>(), gh<_i798.Register>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i709.RegisterModule {}
