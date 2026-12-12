import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

const _labelStyle = TextStyle(
  fontSize: 11,
  fontWeight: FontWeight.w600,
  fontFeatures: [FontFeature.tabularFigures()],
  color: Colors.grey,
);

const _percentStyle = TextStyle(
  fontSize: 13,
  fontWeight: FontWeight.w600,
  fontFeatures: [FontFeature.tabularFigures()],
  color: Colors.grey,
);

class InsightComparisonIndicator extends StatelessWidget {
  const InsightComparisonIndicator({
    super.key,
    required this.primaryValue,
    required this.comparisonValue,
    required this.comparisonLabel,
    required this.showPercentOrLabel,
    this.onClick,
  });

  final double? primaryValue;
  final double? comparisonValue;
  final String? comparisonLabel;
  final VoidCallback? onClick;
  final bool showPercentOrLabel;
  static const double _iconSize = 15;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final neutral = theme.colorScheme.onSurfaceVariant;
    final isDark = theme.brightness == Brightness.dark;
    final locale = Localizations.localeOf(context).toString();

    IconData? icon;
    var trendColor = neutral;
    var percent = '—';
    var label = '—';
    bool hasPercent = false;
    bool hasLabel = false;
    TextStyle? percentStyle = _percentStyle;
    if (primaryValue != null && comparisonValue != null && comparisonValue! > 0) {
      final difference = (primaryValue! - comparisonValue!) / comparisonValue!;
      if (difference > 0.005) {
        icon = Icons.trending_up;
        trendColor = isDark ? Colors.green.shade300 : Colors.green.shade700;
        percentStyle = _percentStyle.copyWith(color: trendColor);
      } else if (difference < -0.005) {
        icon = Icons.trending_down;
        trendColor = isDark ? Colors.deepOrange.shade300 : Colors.deepOrange.shade700;
        percentStyle = _percentStyle.copyWith(color: trendColor);
      } else {
        icon = Icons.trending_flat;
      }
      percent = _formatDifference(difference, locale);
      hasPercent = true;
    }

    if (comparisonLabel != null) {
      label = comparisonLabel!;
      hasLabel = true;
    }

    var result = label;
    bool isResultPercent = false;
    if (showPercentOrLabel) {
      if (hasPercent) {
        result = percent;
        isResultPercent = true;
      } else if (hasLabel) {
        result = label;
        trendColor = neutral;
        percentStyle = _labelStyle.copyWith(color: trendColor);
      }
    } else {
      if (hasLabel) {
        result = label;
        trendColor = neutral;
        percentStyle = _labelStyle.copyWith(color: trendColor);
      }
    }

    // Widest realistic text, used only to reserve a stable width.
    // Measured with the same style so the slot width matches the real text.
    final widest = '+${NumberFormat('0.0%', locale).format(9.999)}';
    return GestureDetector(
      onTap: onClick,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          icon == null || !isResultPercent ? const SizedBox.shrink() : Icon(icon, size: _iconSize, color: trendColor),
          Stack(
            alignment: AlignmentDirectional.centerEnd,
            children: [
              ExcludeSemantics(
                child: Opacity(opacity: 0, child: Text(widest, maxLines: 1, style: percentStyle)),
              ),
              Text(result, maxLines: 1, style: percentStyle),
            ],
          ),
        ],
      ),
    );
  }

  /// 10% and above: whole percent. Below 10%: one fixed decimal.
  /// Always signed, and tiny values collapse to 0 so "-0.0%" never appears.
  static String _formatDifference(double difference, String locale) {
    final rounded = difference.abs() < 0.0005 ? 0.0 : difference;
    final pattern = rounded.abs() >= 0.1 ? '0%' : '0.0%';
    final text = NumberFormat(pattern, locale).format(rounded);
    return rounded > 0 ? '+$text' : text;
  }
}
