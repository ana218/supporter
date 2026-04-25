import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/res/app_response.dart';
import '../../theme/theme.dart';
import 'custom_animated_widget.dart';
import 'custom_null_widget_api.dart';

class PublicListView<T> extends StatefulWidget {
  const PublicListView({
    super.key,
    this.condition,
    this.isLoading = true,
    this.controller,
    required this.items,
    required this.itemBuilder,
    this.initFunction,
    this.onRefresh,
    this.callInfiniteScroll,
    this.scrollDirection = Axis.vertical,
    this.height,
    this.isGridView = false,
    this.gridMaxCross,
    this.gridAspectRatio,
    this.shrinkWrap = false,
    this.primary,
    this.padding,
    this.mainAxisSpacing,
    this.crossAxisSpacing,
    this.physics,
    this.rowItemCount,
  });

  final ScrollController? controller;
  final bool? condition;
  final bool isLoading;
  final List<T?> items;
  final Future<void> Function()? initFunction;
  final Future<void> Function()? onRefresh;
  final Future<void> Function()? callInfiniteScroll;
  final Widget Function(BuildContext context, T? item, int index) itemBuilder;
  final Axis scrollDirection;
  final double? height;
  final bool isGridView;
  final double? gridMaxCross;
  final double? gridAspectRatio;
  final double? padding;
  final bool shrinkWrap;
  final bool? primary;
  final double? mainAxisSpacing;
  final double? crossAxisSpacing;
  final ScrollPhysics? physics;
  final int? rowItemCount;

  @override
  State<PublicListView<T>> createState() => _PublicListViewState<T>();
}

class _PublicListViewState<T> extends State<PublicListView<T>> {
  bool isLoadingMore = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (widget.initFunction != null) await widget.initFunction?.call();
    });
  }

  Future<void> _loadMore() async {
    if (isLoadingMore) return; // 🚀 حماية من التكرار
    setState(() => isLoadingMore = true);

    await widget.callInfiniteScroll?.call();

    if (mounted) {
      setState(() => isLoadingMore = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.app,
      onRefresh: widget.onRefresh ?? () async {},
      child: CustomNullWidgetAPI(
        condition: widget.condition ?? widget.items.isNotEmpty,
        isLoading: widget.isLoading && !isLoadingMore,
        child: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            if (notification is ScrollEndNotification &&
                notification.metrics.pixels >=
                    notification.metrics.maxScrollExtent) {
              _loadMore();
            }
            return false;
          },
          child: SizedBox(
            height: widget.height,
            child: widget.isGridView
                ? GridView.builder(
                    controller: widget.controller,
                    shrinkWrap: widget.shrinkWrap,
                    primary: widget.primary,
                    physics: widget.physics,
                    scrollDirection: widget.scrollDirection,
                    itemCount: widget.items.length + (isLoadingMore ? 1 : 0),
                    padding: EdgeInsets.symmetric(
                      horizontal: widget.padding ?? space15,
                      vertical: widget.padding ?? 0,
                    ),
                    gridDelegate: AppRespons.gridViewWithFixed(
                      mainAxisSpacing: widget.mainAxisSpacing ?? space15,
                      crossAxisSpacing: widget.crossAxisSpacing ?? space15,
                      rowItemCount: widget.rowItemCount ?? 2,
                      // maxCrossAxisExtent: widget.gridMaxCross ?? 200,
                      childAspectRatio: widget.gridAspectRatio ?? .9,
                    ),
                    itemBuilder: (context, index) {
                      if (index == widget.items.length) {
                        // اللودينج يظهر كآخر عنصر
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: CircularProgressIndicator(
                              color: AppColors.app,
                            ),
                          ),
                        );
                      }
                      return CustomAnimatedWidget(
                        child: widget.itemBuilder(
                          context,
                          widget.items[index],
                          index,
                        ),
                      );
                    },
                  )
                : ListView.separated(
                    controller: widget.controller,
                    shrinkWrap: widget.shrinkWrap,
                    primary: widget.primary,
                    physics: widget.physics,
                    scrollDirection: widget.scrollDirection,
                    itemCount: widget.items.length + (isLoadingMore ? 1 : 0),
                    padding: EdgeInsets.symmetric(
                      horizontal: widget.padding ?? space15,
                      vertical: widget.padding ?? 0,
                    ),
                    separatorBuilder: (context, index) =>
                        index < widget.items.length - 1
                        ? SizedBox(
                            width: widget.scrollDirection == Axis.horizontal
                                ? space15
                                : null,
                            height: space15,
                          )
                        : SizedBox.shrink(),
                    itemBuilder: (context, index) {
                      if (index == widget.items.length) {
                        // اللودينج يظهر كآخر عنصر
                        return Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 16),
                            child: CircularProgressIndicator(
                              color: AppColors.app,
                            ),
                          ),
                        );
                      }
                      return CustomAnimatedWidget(
                        child: widget.itemBuilder(
                          context,
                          widget.items[index],
                          index,
                        ),
                      );
                    },
                  ),
          ),
        ),
      ),
    );
  }
}
