import 'package:ecommerce/core/resources/assets_manager.dart';
import 'package:ecommerce/core/resources/color_manager.dart';
import 'package:ecommerce/features/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:ecommerce/features/wishlist/presentation/cubit/wishlist_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HeartButton extends StatelessWidget {
  final String productId;

  const HeartButton({required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WishlistCubit, WishlistState>(
      builder: (context, state) {
        final isInWishlist =
            context.read<WishlistCubit>().isInWishlist(productId);
        final isLoading =
            state is WishlistToggleLoading && state.productId == productId;

        return InkWell(
          customBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          onTap: isLoading
              ? null
              : () => context.read<WishlistCubit>().toggleWishlist(productId),
          child: Material(
            color: ColorManager.white,
            elevation: 5,
            shape: const StadiumBorder(),
            shadowColor: ColorManager.black,
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: isLoading
                  ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : ImageIcon(
                      AssetImage(
                        isInWishlist
                            ? IconsAssets.clickedHeart
                            : IconsAssets.heart,
                      ),
                      color: ColorManager.primary,
                    ),
            ),
          ),
        );
      },
    );
  }
}