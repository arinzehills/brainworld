import 'package:flutter/material.dart';
import 'dart:math';

class AcidBaseTitration extends StatefulWidget {
  @override
  _AcidBaseTitrationState createState() => _AcidBaseTitrationState();
}

class _AcidBaseTitrationState extends State<AcidBaseTitration> {
  double acidVolume = 50.0;
  double baseVolume = 0.0;
  double acidConcentration = 0.1;
  double baseConcentration = 0.1;
  double pH = 7.0;

  void _addBase() {
    setState(() {
      baseVolume += 1.0;
      _calculatepH();
    });
  }

  void _calculatepH() {
    final numerator = acidConcentration * acidVolume;
    final denominator = acidVolume + baseVolume;
    final ratio = numerator / denominator;

    pH = -1 * (log(ratio));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Acid-Base Titration Simulation'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'pH: ${pH.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Acid Volume: ${acidVolume.toStringAsFixed(2)} mL'),
                SizedBox(width: 20),
                Text('Base Volume: ${baseVolume.toStringAsFixed(2)} mL'),
              ],
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _addBase,
              child: Text('Add Base'),
            ),
          ],
        ),
      ),
    );
  }
}
