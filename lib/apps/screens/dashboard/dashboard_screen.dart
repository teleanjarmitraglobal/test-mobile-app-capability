import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:teleanjar/apps/bloc/dashboard_bloc/counter_dashboard_bloc.dart';
import 'package:teleanjar/apps/bloc/dashboard_bloc/counter_dashboard_state.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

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
    final pageBloc = BlocProvider.of<CounterDashboardBloc>(context);
    return BlocBuilder<CounterDashboardBloc, CounterDashboardState>(
      builder: (context, count) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: pageBloc.listScreens[count.countIndex!],
          bottomNavigationBar: BottomNavigationBar(
            elevation: 5,
            type: BottomNavigationBarType.fixed,
            unselectedItemColor: Colors.grey,
            backgroundColor: Colors.white,
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.home, color: Colors.blueAccent),
                icon: Icon(Icons.home_outlined, color: Colors.grey),
                label: 'Beranda',
              ),
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.favorite, color: Colors.blueAccent),
                icon: Icon(Icons.favorite_outline, color: Colors.grey),
                label: 'Favorite Saya',
              ),
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.notifications, color: Colors.blueAccent),
                icon: Icon(Icons.notifications_outlined, color: Colors.grey),
                label: 'Notifikasi',
              ),
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.add, color: Colors.blueAccent),
                icon: Icon(Icons.add_outlined, color: Colors.grey),
                label: 'add Product',
              ),
              BottomNavigationBarItem(
                activeIcon: Icon(Icons.exit_to_app, color: Colors.blueAccent),
                icon: Icon(Icons.exit_to_app_outlined, color: Colors.grey),
                label: 'Keluar',
              ),
            ],
            selectedLabelStyle: GoogleFonts.poppins(
              color: Colors.blueAccent,
              fontWeight: FontWeight.bold,
              fontSize: 11.sp,
              height: 2,
            ),
            unselectedLabelStyle: GoogleFonts.poppins(
              color: Colors.grey,
              height: 2,
              fontWeight: FontWeight.w400,
              fontSize: 11.sp,
            ),
            currentIndex: count.countIndex!,
            selectedItemColor: Colors.blueAccent,
            onTap: (i) => context.read<CounterDashboardBloc>().setCurrentIndex(
              i,
              context,
            ),
          ),
        );
      },
    );
  }
}
