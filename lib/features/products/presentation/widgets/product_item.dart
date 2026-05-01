import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/core/resources/styles_manager.dart';
import 'package:ecommerce/core/routes/routes.dart';
import 'package:ecommerce/core/widgets/heart_button.dart';
import 'package:ecommerce/features/products/domin/entities/Product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductItem extends StatelessWidget {
  final Product product;
  const ProductItem(this.product);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(
        context,
      ).pushNamed(Routes.productDetails, arguments: product),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            // ignore: deprecated_member_use
            color: ColorManager.primary.withOpacity(0.3),
            width: 2,
          ),
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(14.r),
                    ),
                    child: CachedNetworkImage(
                      imageUrl: product.imageCover,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 6.h,
                    right: 6.w,
                    child: HeartButton(onTap: () {}),
                  ),
                ],
              ),
            ),

            Expanded(
              flex: 5,
              child: Padding(
                padding: EdgeInsets.all(6.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    /// 🔸 title + description
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _truncateTitle(product.title),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: getMediumStyle(
                            color: ColorManager.text,
                            fontSize: 14.sp,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          _truncateDescription(product.description),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: getRegularStyle(
                            color: ColorManager.text,
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'EGP ${product.priceAfterDiscount ?? product.price}',
                          style: getRegularStyle(
                            color: ColorManager.text,
                            fontSize: 13.sp,
                          ),
                        ),
                        if (product.priceAfterDiscount != null)
                          Text(
                            'EGP ${product.price}',
                            style: getTextWithLine(),
                          ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Text(
                                'Review (${product.ratingsAverage})',
                                style: getRegularStyle(
                                  color: ColorManager.text,
                                  fontSize: 12.sp,
                                ),
                              ),
                              SizedBox(width: 4.w),
                              const Icon(
                                Icons.star_rate_rounded,
                                color: ColorManager.starRate,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 26.h,
                          width: 26.h,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: ColorManager.primary,
                          ),
                          child: const Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _truncateTitle(String title) {
    final words = title.split(' ');
    return words.length <= 2 ? title : '${words.sublist(0, 2).join(' ')}..';
  }

  String _truncateDescription(String description) {
    final words = description.split(RegExp(r'[\s-]+'));
    return words.length <= 4
        ? description
        : '${words.sublist(0, 4).join(' ')}..';
  }
}
