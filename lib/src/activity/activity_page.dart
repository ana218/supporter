import 'package:flutter/material.dart';

import '../../public/theme/app_colors.dart';
import '../../public/theme/app_text.dart';
import '../../public/theme/theme.dart';
import '../mic and voice/convert_voice_to_text_widget.dart';
import '../widget/stack_floating_widget.dart';
import 'activity_details_page.dart';
import 'view/urgent_action_view.dart';
import 'widget/activity_widget.dart';

const _kItems = [
  ActivityItemData(
    icon: Icons.description_outlined,
    iconColor: Color(0xFF137FEC),
    title: 'New Document Added',
    subtitle: "Sherif's passport scan uploaded to Drive",
    time: '2m ago',
    isUnread: true,
    category: 'Docs',
    description:
        "A new scan of Sherif's passport has been uploaded to the shared Drive folder. The file is now available for review and can be used for visa or travel applications. Please verify the scan quality before submitting.",
    timestamp: 'Apr 25, 2026 · 10:43 AM',
    linkedItem: 'Sherif — Passport',
  ),
  ActivityItemData(
    icon: Icons.event_available,
    iconColor: Colors.green,
    title: 'Task Completed',
    subtitle: 'Car insurance renewal has been processed',
    time: '1h ago',
    isUnread: true,
    category: 'Tasks',
    description:
        'The car insurance renewal for the Toyota was successfully processed and confirmed by the insurance provider. The new policy is valid from May 1, 2026 and covers comprehensive and third-party liability.',
    timestamp: 'Apr 25, 2026 · 09:15 AM',
    linkedItem: 'Toyota — Car Insurance',
  ),
  ActivityItemData(
    icon: Icons.notifications_outlined,
    iconColor: Colors.orange,
    title: 'Reminder Set',
    subtitle: 'Driver license renewal due in 30 days',
    time: '3h ago',
    isUnread: false,
    category: 'Alerts',
    description:
        "A reminder has been set for the renewal of Sherif's driver license. The current license expires on June 1, 2026. Please visit the licensing authority at least 2 weeks before expiry to avoid any penalties.",
    timestamp: 'Apr 25, 2026 · 07:30 AM',
    linkedItem: 'Sherif — Driver License',
  ),
  ActivityItemData(
    icon: Icons.chat_bubble_outline,
    iconColor: Color(0xFF6900A9),
    title: 'New Message',
    subtitle: 'New message from the support team',
    time: '5h ago',
    isUnread: false,
    category: 'Messages',
    description:
        'The support team has sent a message regarding your recent request for document verification. They have confirmed receipt and will follow up within 2 business days with the required details.',
    timestamp: 'Apr 25, 2026 · 05:10 AM',
    linkedItem: '',
  ),
  ActivityItemData(
    icon: Icons.cloud_upload_outlined,
    iconColor: Colors.teal,
    title: 'File Uploaded',
    subtitle: 'Toyota car insurance PDF saved',
    time: 'Yesterday',
    isUnread: false,
    category: 'Docs',
    description:
        'The Toyota car insurance policy PDF has been saved to your documents. The file includes the full policy details, coverage summary, and emergency contact numbers for the insurer.',
    timestamp: 'Apr 24, 2026 · 03:50 PM',
    linkedItem: 'Toyota — Car Insurance',
  ),
  ActivityItemData(
    icon: Icons.check_circle_outline,
    iconColor: Colors.green,
    title: 'Profile Updated',
    subtitle: 'Contact info for Sherif has been updated',
    time: 'Yesterday',
    isUnread: false,
    category: 'Tasks',
    description:
        "The contact information in Sherif's profile has been updated, including the mobile number and email address. These changes will be reflected across all linked documents and reminders.",
    timestamp: 'Apr 24, 2026 · 11:20 AM',
    linkedItem: 'Sherif',
  ),
];

const _kFilters = ['All', 'Unread', 'Docs', 'Alerts'];

class ActivityPage extends StatefulWidget {
  const ActivityPage({super.key});

  @override
  State<ActivityPage> createState() => _ActivityPageState();
}

class _ActivityPageState extends State<ActivityPage> {
  int _filterIndex = 0;
  bool _allRead = false;

  int get _unreadCount =>
      _allRead ? 0 : _kItems.where((e) => e.isUnread).length;

  List<ActivityItemData> get _filtered {
    final items = _kItems.map((e) {
      return _allRead && e.isUnread
          ? ActivityItemData(
              icon: e.icon,
              iconColor: e.iconColor,
              title: e.title,
              subtitle: e.subtitle,
              time: e.time,
              isUnread: false,
              category: e.category,
            )
          : e;
    }).toList();

    switch (_filterIndex) {
      case 1:
        return items.where((e) => e.isUnread).toList();
      case 2:
        return items.where((e) => e.category == 'Docs').toList();
      case 3:
        return items.where((e) => e.category == 'Alerts').toList();
      default:
        return items;
    }
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;

    return StackFloatingWidget(
      floatingWidget: ConvertVoiceToTextWidget(
        textResult: (val) {
          print('val == $val');
        },
      ),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: UrgentActionView()),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                space15,
                space20,
                space15,
                space5,
              ),
              child: Row(
                children: [
                  Text('Activity', style: AppText.bodyL),
                  const SizedBox(width: 8),
                  if (_unreadCount > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.app,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '$_unreadCount new',
                        style: AppText.whiteS.copyWith(fontSize: 11),
                      ),
                    ),
                  const Spacer(),
                  if (_unreadCount > 0)
                    GestureDetector(
                      onTap: () => setState(() => _allRead = true),
                      child: Text('Mark all read', style: AppText.titleS),
                    ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: space15),
                itemCount: _kFilters.length,
                separatorBuilder: (context2, index2) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final selected = _filterIndex == i;
                  return GestureDetector(
                    onTap: () => setState(() => _filterIndex = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: selected ? AppColors.app : AppColors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: selected
                              ? AppColors.app
                              : AppColors.grey.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Text(
                        _kFilters[i],
                        style: selected ? AppText.whiteS : AppText.greyS,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: space10)),
          if (filtered.isEmpty)
            const SliverFillRemaining(child: _EmptyState())
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => ActivityWidget(
                  item: filtered[index],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          ActivityDetailsPage(item: filtered[index]),
                    ),
                  ),
                ),
                childCount: filtered.length,
              ),
            ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.app.withValues(alpha: 0.08),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.inbox_outlined,
              size: 34,
              color: AppColors.app,
            ),
          ),
          const SizedBox(height: space15),
          Text('No activity yet', style: AppText.bodyM),
          const SizedBox(height: space5),
          Text('Nothing to show for this filter', style: AppText.greyS),
        ],
      ),
    );
  }
}
