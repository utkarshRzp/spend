import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ExpensesPieChart extends StatelessWidget {
  final Map<String, double> categoryExpenses;

  const ExpensesPieChart({required this.categoryExpenses});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sections: categoryExpenses.entries.map((entry) {
                final category = entry.key;
                final amount = entry.value;
                return PieChartSectionData(
                  value: amount,
                  title: '',
                  color: _getCategoryColor(category),
                  radius: 50,
                );
              }).toList(),
              sectionsSpace: 0,
              centerSpaceRadius: 40,
              borderData: FlBorderData(show: false),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: categoryExpenses.keys.map((category) {
            return _buildLegendItem(category, _getCategoryColor(category));
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildLegendItem(String category, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          color: color,
        ),
        const SizedBox(width: 4),
        Text(category),
      ],
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Food':
        return Colors.cyan;
      case 'Healthcare':
        return Colors.purple;
      case 'Learning':
        return Colors.blue;
      case 'House rental':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }
}
