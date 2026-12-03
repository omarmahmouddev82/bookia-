import 'package:bookia/core/theme/app_color.dart';
import 'package:bookia/core/theme/app_text_style.dart';
import 'package:bookia/feature/wishlist/presentation/cubit/wishlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ProductHeader extends StatefulWidget {
  final int? productId;

  const ProductHeader({super.key, this.productId});

  @override
  State<ProductHeader> createState() => _ProductHeaderState();
}

class _ProductHeaderState extends State<ProductHeader> {
  bool isSaved = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    final state = context.read<WishlistCubit>().state;
    if (state is WishlistSuccess) {
      isSaved = state.wishlistData?.products?.any((p) => p.id == widget.productId,) ?? false;
    }
  }

  Future<void> _toggleSave() async {
    final id = widget.productId;
    if (id == null || isLoading) return;

    setState(() => isLoading = true);
    final cubit = context.read<WishlistCubit>();

    final success = isSaved? await cubit.removeFromWishlist(id) : await cubit.addToWishlist(id);

    if (!mounted) return;
    setState(() {
      isLoading = false;
      if (success) isSaved = !isSaved;
    });

    if (!success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Something went wrong, try again')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () => Navigator.pop(context),
          borderRadius: BorderRadius.circular(12.r),
          child: Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: AppColor.outlineGray),
            ),
            child: Icon(
              Icons.arrow_back_ios_new,
              size: 18.r,
              color: AppColor.black,
            ),
          ),
        ),
        const Spacer(),
        Center(
          child: Text(
            'Book Details',
            style: AppTextStyle.dmRegular24.copyWith(color: AppColor.black),
          ),
        ),
        const Spacer(),
        IconButton(
          onPressed: _toggleSave,
          icon: isSaved
              ? Icon(Icons.bookmark, color: AppColor.mainColor, size: 24.r)
              : SvgPicture.asset('assets/icons/Bookmark.svg'),
        ),
      ],
    );
  }
}