import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teleanjar/apps/bloc/home_bloc/counter_home_bloc.dart';
import 'package:teleanjar/apps/bloc/home_bloc/counter_home_state.dart';
import 'package:teleanjar/apps/screens/detail_product/detail_product_screen.dart';
import 'package:teleanjar/apps/shared/utils/utils.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
    final pageBloc = BlocProvider.of<CounterHomeBloc>(context);
    return BlocBuilder<CounterHomeBloc, CounterHomeState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: state.isLoading == true
              ? Center(child: RefreshProgressIndicator())
              : state.listProduct!.isEmpty
              ? Text(
                  "Data Kosong",
                  style: GoogleFonts.poppins(
                    color: Colors.black54,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () async {
                    pageBloc.setData(context);
                  },
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 56.h),
                        SizedBox(
                          width: 1.sw,
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            itemCount: state.listProduct?.length,
                            itemBuilder: (_, i) {
                              final data = state.listProduct?[i];
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => DetailProductScreen(
                                        dataProduct: data,
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  width: 1.sw,
                                  padding: EdgeInsets.all(8.sp),
                                  margin: EdgeInsets.only(
                                    bottom: 16.h,
                                    left: 20.w,
                                    right: 20.w,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(
                                          0xff37484B,
                                        ).withValues(alpha: 0.25),
                                        blurRadius: 10,
                                        offset: const Offset(0, 3),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 70.w,
                                        height: 70.h,
                                        decoration: BoxDecoration(
                                          color: Colors.green[800],
                                          borderRadius: BorderRadius.circular(
                                            10.r,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            "${data?.status}",
                                            style: GoogleFonts.poppins(
                                              color: Colors.white,
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10.w),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "${data?.name}",
                                            style: GoogleFonts.poppins(
                                              color: Colors.black87,
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          SizedBox(
                                            width: 1.sw - 137.w,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      "Harga ${formatRupiah(data?.price?.toDouble() ?? 0.0)}",
                                                      style:
                                                          GoogleFonts.poppins(
                                                            color: Colors.green,
                                                            fontSize: 14.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                    ),
                                                    Text(
                                                      "Biaya Max Cabang ${formatRupiah(data?.maxBranchFee?.toDouble() ?? 0.0)}",
                                                      style:
                                                          GoogleFonts.poppins(
                                                            color:
                                                                Colors.black87,
                                                            fontSize: 12.sp,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                                Column(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      "Biaya Admin",
                                                      style:
                                                          GoogleFonts.poppins(
                                                            color:
                                                                Colors.black87,
                                                            fontSize: 14.sp,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                          ),
                                                    ),
                                                    Text(
                                                      formatRupiah(
                                                        data?.admin
                                                                ?.toDouble() ??
                                                            0.0,
                                                      ),
                                                      style:
                                                          GoogleFonts.poppins(
                                                            color: Colors.green,
                                                            fontSize: 12.sp,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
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
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}
