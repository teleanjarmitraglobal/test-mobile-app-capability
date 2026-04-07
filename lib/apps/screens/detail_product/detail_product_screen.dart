import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teleanjar/apps/bloc/detail_product_bloc/counter_detail_product_bloc.dart';
import 'package:teleanjar/apps/bloc/detail_product_bloc/counter_detail_product_state.dart';
import 'package:teleanjar/apps/commons/models/product_model.dart';
import 'package:teleanjar/apps/shared/utils/alert.dart';
import 'package:teleanjar/apps/shared/utils/utils.dart';

class DetailProductScreen extends StatelessWidget {
  const DetailProductScreen({super.key, this.dataProduct});
  final ProductData? dataProduct;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size.width;
    final isIpad = (size >= 600);

    if (Platform.isAndroid) {
      ScreenUtil.init(context, designSize: const Size(440, 956));
    } else if (isIpad) {
      ScreenUtil.init(context, designSize: const Size(1024, 1366));
    } else {
      ScreenUtil.init(context, designSize: const Size(440, 956));
    }
    final pageBloc = BlocProvider.of<CounterDetailProductBloc>(context);
    return BlocBuilder<CounterDetailProductBloc, CounterDetailProductState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 56.h),
                Row(
                  children: [
                    Image.asset(
                      width: 155.w,
                      'assets/images/logo.png',
                      fit: BoxFit.fitWidth,
                    ),
                    SizedBox(width: 20.w),
                    Text(
                      'Teleanjar Mitra Global',
                      style: GoogleFonts.poppins(
                        color: Colors.black87,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 120.w,
                      height: 120.h,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Center(
                        child: Text(
                          "${dataProduct?.status}",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "${dataProduct?.name}",
                          style: GoogleFonts.poppins(
                            color: Colors.black87,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(
                       
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Harga ${formatRupiah(dataProduct?.price?.toDouble() ?? 0.0)}",
                                    style: GoogleFonts.poppins(
                                      color: Colors.green,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                   Text(
                                    "${dataProduct?.code}",
                                    style: GoogleFonts.poppins(
                                      color: Colors.blue,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Text(
                                    "Biaya Max Cabang ${formatRupiah(dataProduct?.maxBranchFee?.toDouble() ?? 0.0)}",
                                    style: GoogleFonts.poppins(
                                      color: Colors.black87,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                   Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Biaya Admin ",
                                    style: GoogleFonts.poppins(
                                      color: Colors.black87,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  Text(
                                    formatRupiah(
                                      dataProduct?.admin?.toDouble() ?? 0.0,
                                    ),
                                    style: GoogleFonts.poppins(
                                      color: Colors.green,
                                      fontSize: 12.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                                ],
                              ),
                             
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 20.h),
                Row(
                  children: [
                    SizedBox(
                      width: 120.w,
                      height: 120.h,
                      child: FutureBuilder<Uint8List?>(
                        future: pageBloc.getImageWithHeader(
                          dataProduct!.productGroup!.file!,
                        ),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          if (snapshot.hasError) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              toastNotificationRed(context, "image Error");
                            });

                            return const SizedBox();
                          }
                          if (snapshot.hasData) {
                            return Image.memory(
                              width: 120.w,
                              height: 120.h,
                              snapshot.data!,
                              fit: BoxFit.cover,
                            );
                          }

                          return const Text("Gagal load image");
                        },
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dataProduct?.productGroup?.name ?? '',
                          style: GoogleFonts.poppins(
                            color: Colors.black87,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "${dataProduct?.productGroup?.createdAt?.day}-${dataProduct?.productGroup?.createdAt?.month}-${dataProduct?.productGroup?.createdAt?.year}",
                          style: GoogleFonts.poppins(
                            color: Colors.black87,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    SizedBox(
                      width: 120.w,
                      height: 120.h,
                      child: FutureBuilder<Uint8List?>(
                        future: pageBloc.getImageWithHeader(
                          dataProduct!.productGroup!.productSubCategory!.file!,
                        ),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                          if (snapshot.hasError) {
                            WidgetsBinding.instance.addPostFrameCallback((_) {
                              toastNotificationRed(context, "image Error");
                            });

                            return const SizedBox();
                          }
                          if (snapshot.hasData) {
                            return Image.memory(
                              width: 120.w,
                              height: 120.h,
                              snapshot.data!,
                              fit: BoxFit.cover,
                            );
                          }

                          return const Text("Gagal load image");
                        },
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          dataProduct?.productGroup?.productSubCategory?.name ??
                              '',
                          style: GoogleFonts.poppins(
                            color: Colors.black87,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          "${dataProduct?.productGroup?.productSubCategory?.createdAt?.day}-${dataProduct?.productGroup?.productSubCategory?.createdAt?.month}-${dataProduct?.productGroup?.productSubCategory?.createdAt?.year}",
                          style: GoogleFonts.poppins(
                            color: Colors.black87,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
