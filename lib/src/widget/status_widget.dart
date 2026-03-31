import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/activity/activity_cubit.dart';
import '../../public/shared/strings.dart';
import '../../public/theme/app_colors.dart';
import '../../public/theme/app_text.dart';
import '../../public/theme/theme.dart';
import '../../public/widgets/const/custom_container_widget.dart';
import 'pub_text_style.dart';

class StatusWidget extends StatelessWidget {
  const StatusWidget({
    super.key,
    this.status,
    this.color,
    this.onTap,
    this.date,
  });
  final String? status;
  final String? date;
  final Color? color;
  final Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      boxShadow: false,
      borderRadius: 100,
      onTap: onTap,
      paddingType: EdgeInsets.symmetric(horizontal: space10, vertical: 3),
      color: status == 'I' && context.read<ActivityCubit>().isBeforeToday(date)
          ? AppColors.red.withOpacity(.2)
          : status == 'I'
          ? AppColors.blue.withOpacity(.2)
          : status == 'P'
          ? AppColors.orange.withOpacity(.2)
          : status == 'D'
          ? AppColors.green.withOpacity(.2)
          : status == 'A'
          ? AppColors.greenAccent.withOpacity(.2)
          : status == 'S'
          ? AppColors.yellow.withOpacity(.2)
          : status == 'C'
          ? AppColors.red.withOpacity(.2)
          : status == 'R'
          ? AppColors.pink.withOpacity(.2)
          : color?.withOpacity(.2) ?? AppColors.orange.withOpacity(.2),
      child: PubTextStyle(
        status == 'I'
            ? Strings.inProgress
            : status == 'P'
            // || status == 'A'
            ? Strings.pending
            : status == 'D'
            ? Strings.done
            : status == 'A'
            ? Strings.approve
            : status == 'S'
            ? Strings.submit
            : status == 'C'
            ? Strings.cancel
            : status == 'R'
            ? Strings.returnStatus
            : status,
        style: AppText.bodyS.copyWith(
          color:
              status == 'I' && context.read<ActivityCubit>().isBeforeToday(date)
              ? AppColors.red
              : status == 'I'
              ? AppColors.blue
              : status == 'P'
              ? AppColors.orange
              : status == 'D'
              ? AppColors.green
              : status == 'A'
              ? AppColors.greenAccent
              : status == 'S'
              ? AppColors.yellow
              : status == 'C'
              ? AppColors.red
              : status == 'R'
              ? AppColors.pink
              : color ?? AppColors.orange,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
