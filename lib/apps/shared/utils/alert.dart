
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:motion_toast/motion_toast.dart';

void toastNotificationRed(BuildContext context, String message) {
  MotionToast.warning(
          title: Text(
            "Warning",
            style: GoogleFonts.poppins(
                color: Colors.black87, fontSize: 14, fontWeight: FontWeight.w600),
          ),
          description: Text(message, style: GoogleFonts.poppins(
                color: Colors.black87, fontSize: 12, fontWeight: FontWeight.w400),))
      .show(context);
}

void toastNotificationSucces(BuildContext context, String message) {
  MotionToast.success(title:  Text("Sukses",style: GoogleFonts.poppins(
                color: Colors.black87, fontSize: 14, fontWeight: FontWeight.w600),
          ),
          description: Text(message, style: GoogleFonts.poppins(
                color: Colors.white, fontSize: 12, fontWeight: FontWeight.w400),))
      .show(context);
}
