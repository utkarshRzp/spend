import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ExpensesBarChart extends StatelessWidget {
  final List<double> weeklyExpenses;

  const ExpensesBarChart({required this.weeklyExpenses});

  @override
  Widget build(BuildContext context) {
    // Generate the last 7 days
    List<DateTime> last7Days = List.generate(7, (index) {
      return DateTime.now().subtract(Duration(days: 6 - index));
    });

    return SizedBox(
      height: 200, // Decrease the height as needed
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: (weeklyExpenses.reduce((a, b) => a > b ? a : b) * 1.1).toDouble(), // To leave some space at the top
          titlesData: FlTitlesData(
            // leftTitles: AxisTitles(
            //   sideTitles: SideTitles(showTitles: true),
            // ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false)
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false)
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, meta) {
                  // Format the date to display on the x-axis
                  final date = last7Days[value.toInt()];
                  final formattedDate = DateFormat('dd/MM').format(date);
                  return Padding(
                    padding: const EdgeInsets.only(top: 0.0),
                    child: Text(formattedDate, style: TextStyle(fontStyle: FontStyle.italic),),
                  );
                },
              ),
            ),
          ),
          gridData: FlGridData(show: true),
          borderData: FlBorderData(
            show: true,
            border: Border.all(color: Colors.grey, width: 1),
          ),
          barGroups: weeklyExpenses.asMap().entries.map((entry) {
            int index = entry.key;
            double expense = entry.value;
            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: expense,
                  color: Colors.blue,
                  width: 16,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
