import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/network/image_builder.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/product_viewmodel.dart';

class ProductDetailScreen extends ConsumerWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productState = ref.watch(productDetailProvider(productId));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Product Details"),
        backgroundColor: Colors.blueAccent,
      ),
      body: productState.when(
        data: (product) => SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 4 / 3, // ✅ dynamic height based on width
                child: ApiImage(
                  imageUrl: product.productUrl ?? '',
                  fit: BoxFit.cover,
                ),
              ),
              // ClipRRect(
              //   borderRadius: BorderRadius.circular(12.r),
              //   child: ApiImage(
              //     filename: product.filename,
              //     pathname: product.path,
              //     width: double.infinity,
              //     height: 250.h,
              //     fit: BoxFit.cover,
              //   ),
              // ),
              SizedBox(height: 16.h),
              Text(
                product.name,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                "₹${product.price.toStringAsFixed(0)}",
                style: TextStyle(
                  fontSize: 18.sp,
                  color: Colors.green[700],
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 8.h),
              Text(
                "Category: ${product.category}",
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.grey[700],
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                "Details:",
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                product.details,
                style: TextStyle(fontSize: 14.sp, color: Colors.black87),
              ),
            ],
          ),
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text("Error: $err")),
      ),
    );
  }
}
