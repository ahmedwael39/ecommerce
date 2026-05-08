import 'package:ecommerce/core/di/service_locator.dart';
import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce/core/widgets/product_counter.dart';
import 'package:ecommerce/features/products/domin/entities/Product.dart';
import 'package:ecommerce/features/products/presentation/cubit/product_cubit.dart';
import 'package:ecommerce/features/products/presentation/cubit/product_state.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_description.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_image.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_label.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_rating.dart';
import 'package:ecommerce/features/products/presentation/widgets/product_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetails extends StatefulWidget {
  const ProductDetails();

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  final _productsCubit = serviceLocator.get<ProductCubit>();

  @override
  Widget build(BuildContext context) {
    final productdetails =
        ModalRoute.of(context)!.settings.arguments as Product;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Product Details',
          style: getMediumStyle(
            color: ColorManager.appBarTitle,
          ).copyWith(fontSize: 20.sp),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const ImageIcon(
              AssetImage(IconsAssets.search),
              color: ColorManager.primary,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: ColorManager.primary,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsetsDirectional.only(
            start: 16.w,
            end: 16.w,
            bottom: 50.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProductSlider(
                items: productdetails.images
                    .map((imageURL) => ProductImage(
                          imageUrl: imageURL,
                          productId: productdetails.id, // ✅ productdetails مش product
                        ))
                    .toList(),
                initialIndex: 0,
              ),
              SizedBox(height: 24.h),
              ProductLabel(
                name: productdetails.title,
                price:
                    'EGP ${productdetails.priceAfterDiscount ?? productdetails.price}',
              ),
              SizedBox(height: 16.h),
              Row(
                children: [
                  Expanded(
                    child: ProductRating(
                      buyers: '${productdetails.sold}',
                      rating:
                          '${productdetails.ratingsAverage} (${productdetails.ratingsQuantity})',
                    ),
                  ),
                  ProductCounter(
                    initialValue: _productsCubit.productQuantity,
                    onIncrement: _productsCubit.changeProductQuantity,
                    onDecrement: _productsCubit.changeProductQuantity,
                  ),
                ],
              ),
              SizedBox(height: 16.h),
              ProductDescription(description: productdetails.description),
              SizedBox(height: 48.h),
              Row(
                children: [
                  Column(
                    children: [
                      Text(
                        'Total price',
                        style: getMediumStyle(
                          // ignore: deprecated_member_use
                          color: ColorManager.primary.withOpacity(.6),
                        ).copyWith(fontSize: 18.sp),
                      ),
                      SizedBox(height: 12.h),
                      BlocProvider(
                        create: (context) => _productsCubit,
                        child: BlocBuilder<ProductCubit, ProductState>(
                          builder: (context, state) {
                            return Text(
                              'EGP ${(_productsCubit.productQuantity * (productdetails.priceAfterDiscount ?? productdetails.price))}',
                              style: getMediumStyle(
                                color: ColorManager.appBarTitle,
                              ).copyWith(fontSize: 18.sp),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(width: 33.w),
                  Expanded(
                    child: CustomElevatedButton(
                      label: 'Add to cart',
                      onTap: () {},
                      prefixIcon: const Icon(
                        Icons.add_shopping_cart_outlined,
                        color: ColorManager.white,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}