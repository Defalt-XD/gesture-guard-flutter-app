// Import Flutter material package and chart library
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

// ActivityAnalysis is a stateless widget for displaying activity analytics
class ActivityAnalysis extends StatelessWidget {
  const ActivityAnalysis({super.key});

  @override
  Widget build(BuildContext context) {
    // Build the activity analysis page UI
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Activity Analysis',
          style: TextStyle(
              fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black45),
        ),
        backgroundColor: Colors.teal,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'Assets/images/activity_analysis.jpg', // Path to your background image
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Activity Performance Analysis',
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.black45),
                  ),
                  const SizedBox(height: 10),
                  _performanceAnalysisCard(
                    title: 'Average Activity Duration',
                    value: '35 min',
                    icon: Icons.timer,
                    color: Colors.white,
                  ),
                  _performanceAnalysisCard(
                    title: 'Total Distance Covered',
                    value: '12 km',
                    icon: Icons.directions_walk,
                    color: Colors.white,
                  ),
                  _performanceAnalysisCard(
                    title: 'Best Performance (km)',
                    value: '1km',
                    icon: Icons.directions_bike,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    'Activity Performance Graph (Steps, Calories, Workout Duration)',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black45),
                  ),
                  const SizedBox(height: 5),
                  _activityBarChart(),
                  const SizedBox(height: 30),
                  const Text(
                    'Daily Activities Statistics',
                    style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black45),
                  ),
                  const SizedBox(height: 10),
                  _activityStatsList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Private method to create performance analysis cards
  Widget _performanceAnalysisCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(35),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blueGrey,
          borderRadius: BorderRadius.circular(15),
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(icon, size: 40, color: color),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: color,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Private method to create the activity bar chart
  Widget _activityBarChart() {
    return SizedBox(
      height: 300,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: 10000,
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(show: false),
          borderData: FlBorderData(show: false),
          gridData: FlGridData(show: false),
          barGroups: [
            BarChartGroupData(
              x: 0,
              barsSpace: 4,
              barRods: [
                BarChartRodData(
                  toY: 7000,
                  color: Colors.orange,
                  width: 22,
                ),
              ],
            ),
            BarChartGroupData(
              x: 1,
              barsSpace: 4,
              barRods: [
                BarChartRodData(
                  toY: 350,
                  color: Colors.red,
                  width: 22,
                ),
              ],
            ),
            BarChartGroupData(
              x: 2,
              barsSpace: 4,
              barRods: [
                BarChartRodData(
                  toY: 45,
                  color: Colors.blue,
                  width: 22,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Private method to create the activity statistics list
  Widget _activityStatsList() {
    return Column(
      children: [
        _activityStatsCard(
          activity: 'Walking',
          steps: '5,000 steps',
          duration: '30 min',
        ),
        _activityStatsCard(
          activity: 'Running',
          steps: '2,000 steps',
          duration: '15 min',
        ),
        _activityStatsCard(
          activity: 'Cycling',
          steps: '1 km',
          duration: '10 min',
        ),
        _activityStatsCard(
          activity: 'Strength Training',
          steps: 'No steps',
          duration: '30 min',
        ),
      ],
    );
  }

  // Private method to create individual activity statistics cards
  Widget _activityStatsCard({
    required String activity,
    required String steps,
    required String duration,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        padding: const EdgeInsets.all(15),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              activity,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  steps,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 5),
                Text(
                  duration,
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
