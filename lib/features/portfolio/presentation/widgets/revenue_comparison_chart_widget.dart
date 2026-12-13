import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/theme/app_theme.dart';

class RevenueComparisonChartWidget extends StatefulWidget {
  final double? baseRevenue;
  final String currencySymbol;

  const RevenueComparisonChartWidget({
    super.key,
    this.baseRevenue,
    this.currencySymbol = 'ر.س',
  });

  @override
  State<RevenueComparisonChartWidget> createState() => _RevenueComparisonChartWidgetState();
}

class _RevenueComparisonChartWidgetState extends State<RevenueComparisonChartWidget> {
  int _activeIndex = 0; // Default initial state starts at index 0 (Sunday / 0 baseline)

  List<Map<String, dynamic>> _generateDynamicChartPoints(double revenue) {
    // Dynamic daily distribution ratios for current and previous week
    final days = [
      {'name': 'الأحد (Sunday)', 'ratio': 0.08, 'prevRatio': 0.07, 'x': 0.15, 'y': 0.90, 'py': 0.92},
      {'name': 'الإثنين (Monday)', 'ratio': 0.12, 'prevRatio': 0.10, 'x': 0.28, 'y': 0.75, 'py': 0.82},
      {'name': 'الثلاثاء (Tuesday)', 'ratio': 0.16, 'prevRatio': 0.13, 'x': 0.40, 'y': 0.60, 'py': 0.72},
      {'name': 'الأربعاء (Wednesday)', 'ratio': 0.19, 'prevRatio': 0.15, 'x': 0.52, 'y': 0.50, 'py': 0.62},
      {'name': 'الخميس (Thursday)', 'ratio': 0.23, 'prevRatio': 0.18, 'x': 0.65, 'y': 0.35, 'py': 0.50},
      {'name': 'الجمعة (Friday)', 'ratio': 0.10, 'prevRatio': 0.09, 'x': 0.78, 'y': 0.25, 'py': 0.42},
      {'name': 'السبت (Saturday)', 'ratio': 0.12, 'prevRatio': 0.11, 'x': 0.90, 'y': 0.18, 'py': 0.32},
    ];

    return days.map((d) {
      final thisVal = revenue * (d['ratio'] as double);
      final lastVal = revenue * (d['prevRatio'] as double);

      return {
        'day': d['name'] as String,
        'thisWeek': _formatAmount(thisVal),
        'lastWeek': _formatAmount(lastVal),
        'xRatio': d['x'] as double,
        'yRatio': d['y'] as double,
        'prevYRatio': d['py'] as double,
      };
    }).toList();
  }

  static String _formatAmount(double amount) {
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(1)}K';
    }
    return amount.toStringAsFixed(0);
  }

  void _updateActivePoint(Offset localPosition, double chartWidth, int pointsLength) {
    final xRatio = (localPosition.dx / chartWidth).clamp(0.10, 0.95);
    int closestIndex = 0;
    double minDistance = double.infinity;

    final points = _generateDynamicChartPoints(widget.baseRevenue ?? 215000.0);

    for (int i = 0; i < points.length; i++) {
      final pointXRatio = points[i]['xRatio'] as double;
      final distance = (xRatio - pointXRatio).abs();
      if (distance < minDistance) {
        minDistance = distance;
        closestIndex = i;
      }
    }

    if (closestIndex != _activeIndex) {
      setState(() {
        _activeIndex = closestIndex;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final revenue = widget.baseRevenue ?? 215000.0;
    final chartPoints = _generateDynamicChartPoints(revenue);

    final activeData = chartPoints[_activeIndex.clamp(0, chartPoints.length - 1)];
    final activeXRatio = activeData['xRatio'] as double;
    final activeYRatio = activeData['yRatio'] as double;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spaceMd),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: Title & Subtitle
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: AppTheme.secondaryTeal.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppTheme.radiusSm),
                  ),
                  child: const Center(
                    child: Text(
                      '\$',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.secondaryTeal,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppTheme.spaceSm),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'revenue_analytics'.tr == 'revenue_analytics' ? 'الإيرادات ومقارنة الأداء' : 'revenue_analytics'.tr,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'الإيراد الشهري المعتمد: ${_formatAmount(revenue)} ${widget.currencySymbol} • اضغط لمتابعة الأيام',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppTheme.spaceLg),

            // Interactive Chart Canvas Container with Touch Detection
            LayoutBuilder(
              builder: (context, constraints) {
                final chartWidth = constraints.maxWidth;
                const chartHeight = 220.0;

                final tooltipLeft = (chartWidth * activeXRatio - 85).clamp(10.0, chartWidth - 180.0);
                final tooltipTop = (chartHeight * activeYRatio - 95).clamp(10.0, chartHeight - 115.0);

                return GestureDetector(
                  onTapDown: (details) => _updateActivePoint(details.localPosition, chartWidth, chartPoints.length),
                  onPanUpdate: (details) => _updateActivePoint(details.localPosition, chartWidth, chartPoints.length),
                  child: SizedBox(
                    height: chartHeight,
                    width: chartWidth,
                    child: Stack(
                      children: [
                        // Custom Bezier Curve Painter
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _RevenueCurveChartPainter(
                              isDark: isDark,
                              activeXRatio: activeXRatio,
                              activeYRatio: activeYRatio,
                              prevYRatio: activeData['prevYRatio'] as double,
                              maxLabelText: '\$${_formatAmount(revenue)}',
                            ),
                          ),
                        ),

                        // Interactive Floating Dark Tooltip Popover Card
                        Positioned(
                          top: tooltipTop,
                          left: tooltipLeft,
                          child: Container(
                            width: 175,
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A), // Dark Navy popover background
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.35),
                                  blurRadius: 12,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  activeData['day'] as String,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                // Row 1: This Week (Blue Box)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 12,
                                          height: 12,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF2563EB), // Vibrant Blue
                                            borderRadius: BorderRadius.circular(3),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        const Text(
                                          'هذا الأسبوع',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      '${activeData['thisWeek']} ${widget.currencySymbol}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Inter',
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                // Row 2: Last Week (Grey Box)
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 12,
                                          height: 12,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFCBD5E1), // Light Grey
                                            borderRadius: BorderRadius.circular(3),
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        const Text(
                                          'الأسبوع الماضي',
                                          style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      '${activeData['lastWeek']} ${widget.currencySymbol}',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Inter',
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _RevenueCurveChartPainter extends CustomPainter {
  final bool isDark;
  final double activeXRatio;
  final double activeYRatio;
  final double prevYRatio;
  final String maxLabelText;

  _RevenueCurveChartPainter({
    required this.isDark,
    required this.activeXRatio,
    required this.activeYRatio,
    required this.prevYRatio,
    required this.maxLabelText,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double gridY100 = size.height * 0.15;
    final double gridY75 = size.height * 0.50;

    // Draw dashed Y-axis grid lines and labels
    final dashPaint = Paint()
      ..color = isDark ? Colors.white12 : Colors.grey.shade300
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final textStyle = TextStyle(
      color: Colors.grey.shade500,
      fontSize: 10,
      fontFamily: 'Inter',
    );

    void drawDashedLine(double y, String label) {
      const double dashWidth = 5;
      const double dashSpace = 4;
      double startX = 45;
      while (startX < size.width) {
        canvas.drawLine(Offset(startX, y), Offset(startX + dashWidth, y), dashPaint);
        startX += dashWidth + dashSpace;
      }

      final textPainter = TextPainter(
        text: TextSpan(text: label, style: textStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      textPainter.paint(canvas, Offset(0, y - 6));
    }

    drawDashedLine(gridY100, maxLabelText);
    drawDashedLine(gridY75, '\$50K');

    // Calculate Active Point Coordinates
    final activeX = size.width * activeXRatio;
    final activeY = size.height * activeYRatio;

    // Draw Vertical Cursor Line passing through tapped point
    final cursorPaint = Paint()
      ..color = isDark ? Colors.white24 : Colors.grey.shade300
      ..strokeWidth = 1.2;
    canvas.drawLine(Offset(activeX, 10), Offset(activeX, size.height), cursorPaint);

    // Draw Previous Week Curve (Light Grey Line)
    final prevLinePaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    final prevPath = Path()
      ..moveTo(45, size.height * 0.90)
      ..cubicTo(size.width * 0.25, size.height * 0.95, size.width * 0.35, size.height * 0.70, activeX, size.height * prevYRatio)
      ..cubicTo(size.width * 0.70, size.height * 0.60, size.width * 0.85, size.height * 0.30, size.width, size.height * 0.40);

    canvas.drawPath(prevPath, prevLinePaint);

    // Draw Current Week Curve (Vibrant Blue Line)
    final currLinePaint = Paint()
      ..color = const Color(0xFF2563EB)
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke;

    final currPath = Path()
      ..moveTo(45, size.height * 0.90) // Starts cleanly at 0 baseline
      ..cubicTo(size.width * 0.20, size.height * 0.85, size.width * 0.35, size.height * 0.60, activeX, activeY)
      ..cubicTo(size.width * 0.70, size.height * 0.10, size.width * 0.85, size.height * 0.25, size.width, size.height * 0.15);

    canvas.drawPath(currPath, currLinePaint);

    // Draw Active Blue Point Circle on tapped point
    final dotPaint = Paint()
      ..color = const Color(0xFF2563EB)
      ..style = PaintingStyle.fill;

    final dotBorderPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke;

    canvas.drawCircle(Offset(activeX, activeY), 7.0, dotPaint);
    canvas.drawCircle(Offset(activeX, activeY), 7.0, dotBorderPaint);
  }

  @override
  bool shouldRepaint(covariant _RevenueCurveChartPainter oldDelegate) {
    return oldDelegate.isDark != isDark ||
        oldDelegate.activeXRatio != activeXRatio ||
        oldDelegate.activeYRatio != activeYRatio ||
        oldDelegate.maxLabelText != maxLabelText;
  }
}
