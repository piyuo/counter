import 'package:counter_app/control_panel/utils/format_compact_duration.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_l10n/shared_l10n.dart';

import 'info_dialog.dart';

class SummaryMetricData {
  const SummaryMetricData({
    required this.avgOccupancy,
    required this.maxOccupancy,
    required this.avgDwellSeconds,
    required this.maxDwellSeconds,
  });

  final String avgOccupancy;
  final String maxOccupancy;
  final double avgDwellSeconds;
  final int maxDwellSeconds;
}

class MetricStatistics extends StatelessWidget {
  const MetricStatistics({super.key, required this.data, required this.valueColor});

  final SummaryMetricData data;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 0),
      decoration: BoxDecoration(
        color: Colors.blueGrey.withValues(alpha: .05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueGrey.withValues(alpha: .15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              context.l.metric_statistics,
              style: TextStyle(fontSize: 12, color: Colors.black26, decoration: TextDecoration.none),
            ),
          ),

          _SummaryRow(label: context.l.occupancy_mean, value: data.avgOccupancy, valueColor: valueColor),
          _SummaryRow(label: context.l.occupancy_max, value: data.maxOccupancy, valueColor: valueColor),
          const Divider(height: 12, color: Colors.black26, thickness: 0.5),
          _SummaryRow(
            label: context.l.dwell_time_mean,
            value: formatCompactDuration(context, data.avgDwellSeconds.round()),
            valueColor: valueColor,
          ),
          _SummaryRow(
            label: context.l.dwell_time_max,
            value: formatCompactDuration(context, data.maxDwellSeconds),
            valueColor: valueColor,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value, required this.valueColor});

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    Map<String, String> infoContent = {
      context.l.occupancy_mean: context.l.occupancy_mean_help,
      context.l.occupancy_max: context.l.occupancy_max_help,
      context.l.dwell_time_mean: context.l.dwell_time_mean_help,
      context.l.dwell_time_max: context.l.dwell_time_max_help,
    };

    void showInfo(BuildContext context) {
      final content = infoContent[label];
      if (content == null) return;

      showInfoDialog(context: context, title: label, content: content);
    }

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => showInfo(context),
            child: Text(
              label,
              style: TextStyle(fontSize: 12, color: Colors.blueGrey.shade700, decoration: TextDecoration.none),
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: valueColor,
            decoration: TextDecoration.none,
          ),
        ),
      ],
    );
  }
}
