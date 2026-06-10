import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class PantallaInformes extends StatelessWidget {
  const PantallaInformes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estadísticas de uso')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: AspectRatio(
            aspectRatio: 1.5,
            child: BarChart(
              BarChartData(
                barGroups: [
                   BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 5, color: Colors.teal)]),
                   BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 8, color: Colors.teal)]),
                   BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 3, color: Colors.teal)]),
                ],
                titlesData: FlTitlesData(show: true),
                borderData: FlBorderData(show: false),
              )
            ),
          ),
        ),
      ),
    );
  }
}