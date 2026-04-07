import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teleanjar/apps/bloc/login_bloc/counter_login_state.dart';
import 'package:teleanjar/apps/bloc/login_bloc/counter_login_bloc.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  final _formKey = GlobalKey<FormState>();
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
    final pageBloc = BlocProvider.of<CounterLoginBloc>(context);
    return BlocBuilder<CounterLoginBloc, CounterLoginState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.blue[200],
          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 1.sw,
                    height: 1.sh,
                    child: Stack(
                      children: [
                        Positioned(
                          left: 20.w,
                          right: 20.w,
                          top: 100.h,
                          child: Image.asset('assets/images/logo.png'),
                        ),
                        Positioned(
                          left: 20.w,
                          right: 20.w,
                          top: 366.h,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Username",
                                style: GoogleFonts.poppins(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              SizedBox(
                                width: 1.sw,
                                child: TextFormField(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Username tidak boleh kosong";
                                    }
                                    return null;
                                  },
                                  controller: pageBloc.usernameController,
                                  style: GoogleFonts.poppins(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                  ),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: Colors.white,
                                    hintStyle: GoogleFonts.poppins(
                                      color: Colors.black87,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14.sp,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                      borderSide: BorderSide(
                                        color: const Color(0xFFD9D9D9),
                                        width: 1.sp,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                      borderSide: BorderSide(
                                        color: const Color(0xFFD9D9D9),
                                        width: 1.sp,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                      borderSide: BorderSide(
                                        color: const Color(0xFFD9D9D9),
                                        width: 1.sp,
                                      ),
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 20.w,
                                      vertical: 14.h,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 20.h),
                              Text(
                                "Password",
                                style: GoogleFonts.poppins(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.sp,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              SizedBox(
                                width: 1.sw,
                                child: TextFormField(
                                  obscureText: state.isVisibilityPasssword!,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return "Password tidak boleh kosong";
                                    } else if (value.length < 8) {
                                      return "Password harus lebih dari 8 karakter";
                                    }
                                    return null;
                                  },
                                  controller: pageBloc.passwordController,
                                  style: GoogleFonts.poppins(
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 16.sp,
                                  ),
                                  decoration: InputDecoration(
                                    suffixIcon: IconButton(
                                      onPressed: () {
                                        pageBloc.isVisibilityPasssword();
                                      },
                                      icon: Icon(
                                        state.isVisibilityPasssword == true
                                            ? Icons.visibility_outlined
                                            : Icons.visibility_off_outlined,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    filled: true,
                                    fillColor: Colors.white,
                                    hintStyle: GoogleFonts.poppins(
                                      color: Colors.black87,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14.sp,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                      borderSide: BorderSide(
                                        color: const Color(0xFFD9D9D9),
                                        width: 1.sp,
                                      ),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                      borderSide: BorderSide(
                                        color: const Color(0xFFD9D9D9),
                                        width: 1.sp,
                                      ),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8.r),
                                      borderSide: BorderSide(
                                        color: const Color(0xFFD9D9D9),
                                        width: 1.sp,
                                      ),
                                    ),
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 20.w,
                                      vertical: 14.h,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 6.h),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Transform.scale(
                                        scale:
                                            0.8, // kecilin checkbox biar mirip gambar
                                        child: Theme(
                                          data: Theme.of(context).copyWith(
                                            unselectedWidgetColor:
                                                Colors.blue, // outline gold
                                          ),
                                          child: Checkbox(
                                            materialTapTargetSize:
                                                MaterialTapTargetSize
                                                    .shrinkWrap,
                                            value: state.rememberMe ?? false,
                                            onChanged: (value) {
                                              pageBloc.isRememberMe(value!);
                                            },
                                            activeColor: Colors
                                                .blue, // warna centang saat aktif
                                            checkColor: Colors
                                                .white, // warna isi centangnya
                                            shape: RoundedRectangleBorder(
                                              side: BorderSide(
                                                color: Colors.blue,
                                                width: 1.sp,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4.r),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Text(
                                        "Remember this device",
                                        style: GoogleFonts.poppins(
                                          color: Colors.black87,
                                          fontWeight: FontWeight.w400,
                                          fontSize: 14.sp,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 20.h),
                              state.isLoadingLogin == true
                                  ? const Center(
                                      child: RefreshProgressIndicator(),
                                    )
                                  : ElevatedButton(
                                      onPressed: () {
                                        if (_formKey.currentState!.validate()) {
                                          pageBloc.login(context);
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        backgroundColor:
                                            Colors.blue, // Ganti warna jika mau
                                      ),
                                      child: SizedBox(
                                        width: 1.sw,
                                        height: 48.h,
                                        child: Center(
                                          child: Text(
                                            "Sign In",
                                            style: GoogleFonts.poppins(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 16.sp,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ],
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
