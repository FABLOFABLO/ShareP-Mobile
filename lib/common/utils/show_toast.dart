import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:share_prompt/common/constants/app_color.dart';
import 'package:share_prompt/common/constants/app_text_style.dart';

final FToast fToast = FToast();

void showToast(bool isSave, String text, BuildContext context) {
  fToast.showToast(
    child: isSave && Platform.isAndroid
        ? Container()
        : Container(
      height: isSave ? 80 : 40,
      width: MediaQuery.sizeOf(context).width,
      padding: const EdgeInsets.symmetric(horizontal: 26),
      decoration: BoxDecoration(
        color: AppColor.primary,
        borderRadius: isSave
            ? BorderRadius.circular(20)
            : BorderRadius.circular(10),
      ),
      child: Center(
        child: Row(
          children: [
            const Icon(
              Icons.check,
              size: 26,
              color: AppColor.white,
            ),
            const SizedBox(width: 10),
            Text(
              text,
              style: AppTextStyles.caption4.copyWith(
                color: AppColor.white,
              ),
            ),
            const Spacer(),
            Positioned(
              right: 0,
              child: IconButton(
                alignment: Alignment.centerRight,
                padding: EdgeInsets.zero,
                onPressed: () {
                  fToast.removeCustomToast();
                },
                icon: const Icon(
                  Icons.cancel,
                  size: 15,
                  color: AppColor.white,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
    positionedToastBuilder: (context, child, gravity) {
      return Positioned(
        bottom: 140.0,
        left: 28.0,
        right: 28.0,
        child: child,
      );
    },
    toastDuration: const Duration(seconds: 2),
  );
}