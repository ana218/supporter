import 'package:flutter/material.dart';

import '../../public/theme/app_colors.dart';
import '../../public/theme/app_text.dart';
import '../../public/theme/theme.dart';
import 'widget/activity_widget.dart';

class ActivityDetailsPage extends StatefulWidget {
  const ActivityDetailsPage({super.key, required this.item});

  final ActivityItemData item;

  @override
  State<ActivityDetailsPage> createState() => _ActivityDetailsPageState();
}

class _ActivityDetailsPageState extends State<ActivityDetailsPage> {
  late bool _isRead;

  @override
  void initState() {
    super.initState();
    _isRead = !widget.item.isUnread;
  }

  ActivityItemData get item => widget.item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: CustomScrollView(
        slivers: [
          _buildHeader(context),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoCard(item: item, isRead: _isRead),
                const SizedBox(height: space15),
                if (item.description.isNotEmpty) ...[
                  _SectionHeader(title: 'Details'),
                  _DescriptionCard(description: item.description),
                  const SizedBox(height: space15),
                ],
                _SectionHeader(title: 'Info'),
                _MetaCard(item: item),
                const SizedBox(height: space20),
                _ActionButtons(
                  isRead: _isRead,
                  onMarkRead: () => setState(() => _isRead = true),
                  onDismiss: () => Navigator.pop(context),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 220,
      pinned: true,
      backgroundColor: item.iconColor,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
        ),
      ),
      actions: [
        GestureDetector(
          onTap: () {},
          child: Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.share_outlined,
              color: Colors.white,
              size: 20,
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [item.iconColor, item.iconColor.withValues(alpha: 0.75)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(item.icon, color: Colors.white, size: 36),
                ),
                const SizedBox(height: 14),
                Text(
                  item.title,
                  style: AppText.whiteL,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(item.time, style: AppText.whiteS.copyWith(fontSize: 13)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.item, required this.isRead});

  final ActivityItemData item;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(space15, space15, space15, 0),
      padding: const EdgeInsets.all(space15),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(item.subtitle, style: AppText.bodyS)),
              const SizedBox(width: 8),
              _StatusBadge(isRead: isRead, color: item.iconColor),
            ],
          ),
          if (item.category.isNotEmpty) ...[
            const SizedBox(height: space10),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: item.iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(item.icon, color: item.iconColor, size: 12),
                      const SizedBox(width: 4),
                      Text(
                        item.category,
                        style: TextStyle(
                          color: item.iconColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.isRead, required this.color});

  final bool isRead;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isRead
            ? AppColors.grey.withValues(alpha: 0.12)
            : color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: isRead ? AppColors.grey : color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            isRead ? 'Read' : 'Unread',
            style: TextStyle(
              color: isRead ? AppColors.grey : color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _DescriptionCard extends StatelessWidget {
  const _DescriptionCard({required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: space15),
      padding: const EdgeInsets.all(space15),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Text(description, style: AppText.bodyS.copyWith(height: 1.6)),
    );
  }
}

class _MetaCard extends StatelessWidget {
  const _MetaCard({required this.item});

  final ActivityItemData item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: space15),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.grey.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          _MetaRow(
            icon: Icons.access_time_outlined,
            label: 'Date & Time',
            value: item.timestamp.isEmpty ? item.time : item.timestamp,
          ),
          _Divider(),
          _MetaRow(
            icon: Icons.label_outline,
            label: 'Category',
            value: item.category.isEmpty ? '—' : item.category,
          ),
          if (item.linkedItem.isNotEmpty) ...[
            _Divider(),
            _MetaRow(
              icon: Icons.link_outlined,
              label: 'Linked Item',
              value: item.linkedItem,
            ),
          ],
        ],
      ),
    );
  }
}

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: space15, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.grey),
          const SizedBox(width: 12),
          Text(label, style: AppText.greyS),
          const Spacer(),
          Text(value, style: AppText.bodyS),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      thickness: 1,
      color: AppColors.grey.withValues(alpha: 0.1),
      indent: space15,
      endIndent: space15,
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(space15, 0, space15, space10),
      child: Text(title, style: AppText.greyM),
    );
  }
}

class _ActionButtons extends StatelessWidget {
  const _ActionButtons({
    required this.isRead,
    required this.onMarkRead,
    required this.onDismiss,
  });

  final bool isRead;
  final VoidCallback onMarkRead;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: space15),
      child: Column(
        children: [
          if (!isRead)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.app,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                ),
                onPressed: onMarkRead,
                icon: const Icon(Icons.done_all, color: Colors.white, size: 18),
                label: Text('Mark as Read', style: AppText.whiteM),
              ),
            ),
          if (!isRead) const SizedBox(height: space10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppColors.grey.withValues(alpha: 0.4)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: onDismiss,
              icon: Icon(Icons.close, color: AppColors.grey, size: 18),
              label: Text('Dismiss', style: AppText.greyM),
            ),
          ),
        ],
      ),
    );
  }
}
