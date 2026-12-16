import 'package:flutter/widgets.dart';
import 'package:wiremit_app/core/helper.dart';
import 'package:wiremit_app/features/dashboard/models/dashboard_model.dart';
import 'package:wm_ui/wm_ui.dart';

class ActivityTile extends StatelessWidget {
  const ActivityTile(this.item, {super.key});

  final Activity item;

  @override
  Widget build(BuildContext context) {
    final status = item.status.name;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: WmSpacing.sm),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: context.wmColors.neutralBg)),
      ),
      child: ListRow(
        leading: Avatar(item.title[0]),
        title: item.title,
        subtitle: formatTime(item.createdAt),
        trailing: Column(
          crossAxisAlignment: .end,
          mainAxisSize: .min,
          spacing: WmSpacing.xs,
          children: [
            AmountDisplay(
              '${item.currency} ${formatCents(item.ammountMinor)}',
              size: AmountSize.small,
            ),
            StatusChip(
              '${status[0].toUpperCase()}${status.substring(1)}',
              status: toWmStatus(item.status),
            ),
          ],
        ),
      ),
    );
  }
}
