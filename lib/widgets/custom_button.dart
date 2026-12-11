import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool outlined;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final buttonStyle = outlined
        ? OutlinedButton.styleFrom(
            foregroundColor: fbPrimary,
            side: const BorderSide(color: fbPrimary),
            minimumSize: Size(120.w, 38.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
          )
        : ElevatedButton.styleFrom(
            backgroundColor: fbPrimary,
            foregroundColor: Colors.white,
            minimumSize: Size(120.w, 38.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8.r),
            ),
          );

    final button = outlined
        ? OutlinedButton(
            onPressed: onPressed,
            style: buttonStyle,
            child: Text(text),
          )
        : ElevatedButton(
            onPressed: onPressed,
            style: buttonStyle,
            child: Text(text),
          );

    return button;
  }
}
