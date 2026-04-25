import 'package:flutter/material.dart';
import 'package:supporter/public/theme/theme.dart';

import '../../models/publice_model.dart';
import '../../public/widgets/const/custom_tab_bar_widget.dart';
import '../../public/widgets/const/publice_list_view.dart';
import 'widgets/news_card.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> category = ['All', "Flutter", "football", "News"];

    return CustomTabBarWidget(
      margin: EdgeInsets.all(space15),
      fullWeight: true,
      length: category.length,
      tabs: category,
      children: category
          .map(
            (e) => PublicListView<NewsModel>(
              condition: true,
              isLoading: false,
              items: e == 'All'
                  ? newsList
                  : newsList
                        .where((item) => item.category?.contains(e) ?? false)
                        .toList(),
              itemBuilder: (context, item, index) {
                return NewsCard(post: item!);
              },
            ),
          )
          .toList(),
    );
  }
}
