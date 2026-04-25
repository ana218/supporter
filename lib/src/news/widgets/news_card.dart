import 'package:flutter/material.dart';

import '../../../../public/theme/app_colors.dart';
import '../../../../public/theme/app_text.dart';
import '../../../../public/theme/theme.dart';
import '../../../../public/widgets/const/custom_container_widget.dart';
import '../../../models/publice_model.dart';
import '../../../public/widgets/const/custom_image_widget.dart';
import '../../widget/pub_text_style.dart';

class NewsCard extends StatelessWidget {
  const NewsCard({super.key, required this.post});
  final NewsModel post;

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      color: AppColors.white,
      padding: space15,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(post),
          const SizedBox(height: space10),
          PubTextStyle(
            post.title ?? '',
            style: AppText.titleB.copyWith(
              fontSize: 16,
              color: AppColors.black,
            ),
          ),
          const SizedBox(height: 8),
          PubTextStyle(post.content ?? '', style: AppText.bodyS),
          const SizedBox(height: 8),
          if (post.tags?.isNotEmpty ?? false) ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: post.tags!.map((tag) {
                return PubTextStyle(
                  tag,
                  style: AppText.titleB.copyWith(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 8),
          ],
          CustomImageWidget(image: post.image, height: 150, boxShadow: true),
          // const SizedBox(height: 8),
          // _buildFooter(post),
        ],
      ),
    );
  }

  Widget _buildHeader(NewsModel post) {
    return Row(
      children: [
        CustomImageWidget(
          image: post.image,
          borderRadius: 100,
          width: 40,
          height: 40,
          boxShadow: true,
        ),
        const SizedBox(width: space10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PubTextStyle(
                post.userName ?? 'Unknown User',
                style: AppText.titleB.copyWith(
                  fontSize: 14,
                  color: AppColors.black,
                ),
              ),
              PubTextStyle(
                post.date?.toUtc().toString() ?? '',
                style: AppText.greyS.copyWith(fontSize: 12),
              ),
            ],
          ),
        ),
        IconButton(
          icon: Icon(Icons.more_horiz, color: AppColors.grey),
          onPressed: () {},
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
        ),
      ],
    );
  }

  // Widget _buildFooter(NewsModel post) {
  //   return Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [
  //       Row(
  //         children: [
  //           IconActionWidget(
  //             icon: Icons.favorite_border,
  //             text: post.toString(),
  //             color: AppColors.grey,
  //             onTap: () {},
  //           ),
  //           const SizedBox(width: space20),
  //           IconActionWidget(
  //             icon: Icons.chat_bubble_outline,
  //             text: post.toString(),
  //             color: AppColors.grey,
  //             onTap: () {},
  //           ),
  //         ],
  //       ),
  //       IconActionWidget(
  //         icon: Icons.share_outlined,
  //         color: AppColors.grey,
  //         onTap: () {},
  //       ),
  //     ],
  //   );
  // }
}
