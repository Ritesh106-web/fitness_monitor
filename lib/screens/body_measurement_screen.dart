import 'dart:math';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'package:metafit_app/models/body_measurement.dart';
import 'package:metafit_app/utils/app_data_manager.dart';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

class BodyMeasurementScreen extends StatefulWidget {
  const BodyMeasurementScreen({super.key});

  @override
  _BodyMeasurementScreenState createState() => _BodyMeasurementScreenState();
}

class _BodyMeasurementScreenState extends State<BodyMeasurementScreen> {
  late SharedPreferences _prefs;
  List<BodyMeasurement> _measurements = [];

  final _chestController = TextEditingController();
  final _waistController = TextEditingController();
  final _armController = TextEditingController();
  final _thighController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initPrefsAndLoadData();
  }

  Future<void> _initPrefsAndLoadData() async {
    _prefs = Provider.of<SharedPreferences>(context, listen: false);
    await _loadMeasurements();
  }

  Future<void> _loadMeasurements() async {
    _measurements = await AppDataManager.loadBodyMeasurements(_prefs);
    _measurements.sort((a, b) => a.date.compareTo(b.date));
    setState(() {});
  }

  void _addMeasurementEntry() async {
    final newMeasurement = BodyMeasurement(
      date: DateTime.now(),
      chestCm: double.tryParse(_chestController.text),
      waistCm: double.tryParse(_waistController.text),
      armCm: double.tryParse(_armController.text),
      thighCm: double.tryParse(_thighController.text),
    );

    if (newMeasurement.chestCm == null &&
        newMeasurement.waistCm == null &&
        newMeasurement.armCm == null &&
        newMeasurement.thighCm == null) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter at least one measurement.')),
        );
      }
      return;
    }

    _measurements.add(newMeasurement);
    await AppDataManager.saveBodyMeasurements(_prefs, _measurements);
    _chestController.clear();
    _waistController.clear();
    _armController.clear();
    _thighController.clear();
    await _loadMeasurements();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Measurement added!')),
      );
    }
  }

  void _deleteMeasurement(String id) async {
    _measurements.removeWhere((m) => m.id == id);
    await AppDataManager.saveBodyMeasurements(_prefs, _measurements);
    await _loadMeasurements();
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Measurement deleted.')),
      );
    }
  }

  List<FlSpot> _getChartData(List<BodyMeasurement> data, double? Function(BodyMeasurement) getValue) {
    return data.asMap().entries.where((entry) => getValue(entry.value) != null).map((entry) {
      return FlSpot(entry.key.toDouble(), getValue(entry.value)!.toDouble());
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Body Measurements')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Add New Measurement', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            TextField(
              controller: _chestController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Chest (cm)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _waistController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Waist (cm)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _armController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Arm (cm)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _thighController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Thigh (cm)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addMeasurementEntry,
              child: const Text('Add Measurement'),
            ),
            const Divider(height: 30),

            Text('Measurement History', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            _measurements.isEmpty
                ? const Center(child: Text('No measurements logged yet.'))
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _measurements.length,
                    itemBuilder: (context, index) {
                      final m = _measurements[index];
                      return ListTile(
                        title: Text(DateFormat('yyyy-MM-dd').format(m.date)),
                        subtitle: Text(
                            'C: ${m.chestCm ?? '-'} W: ${m.waistCm ?? '-'} A: ${m.armCm ?? '-'} T: ${m.thighCm ?? '-'}'),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _deleteMeasurement(m.id),
                        ),
                      );
                    },
                  ),
            const Divider(height: 30),

            Text('Progress Charts', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            if (_measurements.isEmpty)
              const Center(child: Text('Log measurements to see charts.'))
            else
              Column(
                children: [
                  _buildMeasurementChart('Chest Circumference', _getChartData(_measurements, (m) => m.chestCm)),
                  _buildMeasurementChart('Waist Circumference', _getChartData(_measurements, (m) => m.waistCm)),
                  _buildMeasurementChart('Arm Circumference', _getChartData(_measurements, (m) => m.armCm)),
                  _buildMeasurementChart('Thigh Circumference', _getChartData(_measurements, (m) => m.thighCm)),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMeasurementChart(String title, List<FlSpot> spots) {
    if (spots.isEmpty) return const SizedBox.shrink();

    final double minY = spots.map((e) => e.y).reduce(min) - 5;
    final double maxY = spots.map((e) => e.y).reduce(max) + 5;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
        AspectRatio(
          aspectRatio: 1.7,
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: true),
              titlesData: FlTitlesData(
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    reservedSize: 30,
                    interval: (spots.length > 5) ? (spots.length / 5).ceil().toDouble() : 1,
                    getTitlesWidget: (value, meta) {
                      final int index = value.toInt();
                      if (index >= 0 && index < _measurements.length) {
                        return SideTitleWidget(
                          axisSide: meta.axisSide,
                          child: Text(DateFormat('MM/dd').format(_measurements[index].date),
                            style: const TextStyle(fontSize: 10)),
                        );
                      }
                      return const Text('');
                    },
                  ),
                ),
                leftTitles: const AxisTitles(
                  sideTitles: SideTitles(showTitles: true, reservedSize: 40),
                ),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(
                show: true,
                border: Border.all(color: const Color(0xff37434d), width: 1),
              ),
              lineBarsData: [
                LineChartBarData(
                  spots: spots,
                  isCurved: true,
                  color: Theme.of(context).primaryColor,
                  barWidth: 3,
                  isStrokeCapRound: true,
                  dotData: const FlDotData(show: true),
                  belowBarData: BarAreaData(show: false),
                ),
              ],
              minY: minY,
              maxY: maxY,
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}