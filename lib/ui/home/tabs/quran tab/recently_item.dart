import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_c14/model/sura_model.dart';
import 'package:islami_c14/style/color_manager.dart';

// ignore: must_be_immutable
class RecentlyItem extends StatelessWidget {
  SuraModel suraModel;
  RecentlyItem(this.suraModel, {super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 5.h, horizontal: 7.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color: ColorManager.primary,
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const Spacer(),
              Text(
                suraModel.suraNameEn,
                style: TextStyle(
                  fontSize: 23.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.blackColor,
                ),
              ),
              const Spacer(),
              Text(
                suraModel.suraNameAr,
                style: TextStyle(
                  fontSize: 23.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.blackColor,
                ),
              ),
              const Spacer(),
              Text(
                "${suraModel.versesNumber} Verses  ",
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w700,
                  color: ColorManager.blackColor,
                ),
              ),
              const Spacer(),
            ],
          ),
          Image.asset("assets/imeges/recent.png", width: 151.w, height: 136.h),
        ],
      ),
    );
  }
}
