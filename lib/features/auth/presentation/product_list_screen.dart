import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:riverpod_sm_practise/core/network/image_builder.dart';
import 'package:riverpod_sm_practise/features/auth/presentation/product_detail_screen.dart';
import 'package:riverpod_sm_practise/features/auth/viewmodel/product_viewmodel.dart';

class ProductListScreen extends ConsumerWidget {
  final String companyId;

  const ProductListScreen({super.key, required this.companyId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsState = ref.watch(productListProvider(companyId));

    return Scaffold(
      appBar: AppBar(
        title: const Text("All Products"),
        backgroundColor: Colors.blueAccent,
      ),
      body: productsState.when(
        data: (products) {
          if (products.isEmpty) {
            return const Center(child: Text("No products available"));
          }
          return GridView.builder(
            padding: EdgeInsets.all(16.w),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.7,
            ),
            itemCount: products.length,
            // itemBuilder: (context, index) {
            //   final p = products[index];
            //   return Container(
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(12.r),
            //       color: Colors.white,
            //       boxShadow: [
            //         BoxShadow(
            //           color: Colors.black12,
            //           blurRadius: 6,
            //           offset: const Offset(0, 2),
            //         ),
            //       ],
            //     ),
            //     child: Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: [
            //         ClipRRect(
            //           borderRadius:
            //           BorderRadius.vertical(top: Radius.circular(12.r)),
            //           child: ApiImage(
            //             filename: p.filename,
            //             pathname: p.path,
            //             width: double.infinity,
            //             height: 120.h,
            //             fit: BoxFit.cover,
            //           ),
            //         ),
            //         Padding(
            //           padding: EdgeInsets.all(8.w),
            //           child: Column(
            //             crossAxisAlignment: CrossAxisAlignment.start,
            //             children: [
            //               Text(
            //                 p.name,
            //                 style: TextStyle(
            //                   fontWeight: FontWeight.bold,
            //                   fontSize: 14.sp,
            //                 ),
            //                 maxLines: 1,
            //                 overflow: TextOverflow.ellipsis,
            //               ),
            //               Text(
            //                 "₹${p.price.toStringAsFixed(0)}",
            //                 style: TextStyle(
            //                   color: Colors.green[700],
            //                   fontSize: 13.sp,
            //                 ),
            //               ),
            //               SizedBox(height: 4.h),
            //               Text(
            //                 p.details,
            //                 maxLines: 2,
            //                 overflow: TextOverflow.ellipsis,
            //                 style:
            //                 TextStyle(fontSize: 12.sp, color: Colors.grey),
            //               ),
            //             ],
            //           ),
            //         ),
            //       ],
            //     ),
            //   );
            // },

            itemBuilder: (context, index) {
              final p = products[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductDetailScreen(productId: p.id),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.r),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // AspectRatio(
                      //   aspectRatio: 4 / 3, // ✅ dynamic height based on width
                      //   child: ApiImage(
                      //     imageUrl: p.productUrl ?? '',
                      //     fit: BoxFit.cover,
                      //   ),
                      // ),
                      ClipRRect(
                        borderRadius: BorderRadius.vertical(top: Radius.circular(12.r)),
                        child:
                        ApiImage(
                          imageUrl: p.productUrl ?? '',
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(8.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p.name,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14.sp,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "₹${p.price.toStringAsFixed(0)}",
                              style: TextStyle(
                                color: Colors.green[700],
                                fontSize: 13.sp,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              p.details,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },

          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Error: $err")),
      ),
    );
  }
}
