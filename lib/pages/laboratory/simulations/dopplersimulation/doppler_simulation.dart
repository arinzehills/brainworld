import 'package:brainworld/constants/constant.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;

class DopplerSimulation extends StatefulWidget {
  @override
  _DopplerSimulationState createState() => _DopplerSimulationState();
}

class _DopplerSimulationState extends State<DopplerSimulation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double sourceVelocity = 0; // Velocity of the wave source
  double observerPosition = 0; // Position of the observer
  double waveSpeed = 1; // Speed of the wave

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double get observedFrequency {
    // Doppler formula to calculate observed frequency
    return waveSpeed /
        (waveSpeed - observerPosition) *
        (waveSpeed + sourceVelocity);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Doppler Effect Simulation'),
        backgroundColor: myhomepageBlue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Container(
                  width: 200,
                  height: 200,
                  child: CustomPaint(
                    painter: WavePainter(
                      sourceVelocity: sourceVelocity,
                      observerPosition: observerPosition,
                      waveSpeed: waveSpeed,
                      animationValue: _controller.value,
                    ),
                  ),
                );
              },
            ),
            Text('Source Velocity: ${sourceVelocity.toStringAsFixed(2)} m/s'),
            Slider(
              value: sourceVelocity,
              onChanged: (newValue) {
                setState(() {
                  sourceVelocity = newValue;
                });
              },
              min: -10,
              max: 10,
            ),
            Text('Observer Position: ${observerPosition.toStringAsFixed(2)} m'),
            Slider(
              value: observerPosition,
              onChanged: (newValue) {
                setState(() {
                  observerPosition = newValue;
                });
              },
              min: -10,
              max: 10,
            ),
            Text(
                'Observed Frequency: ${observedFrequency.toStringAsFixed(2)} Hz'),
          ],
        ),
      ),
    );
  }
}

class WavePainter extends CustomPainter {
  final double sourceVelocity;
  final double observerPosition;
  final double waveSpeed;
  final double animationValue;

  WavePainter({
    required this.sourceVelocity,
    required this.observerPosition,
    required this.waveSpeed,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final maxRadius = size.width / 2;

    for (int i = 0; i < 5; i++) {
      final waveCenter =
          center - Offset(sourceVelocity * maxRadius * animationValue, 0);
      final waveRadius = maxRadius * (i + 1) / 5;

      final wavePaint = Paint()
        ..color = Colors.blue.withOpacity(0.5)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;

      canvas.drawCircle(waveCenter, waveRadius, wavePaint);
    }

    final observerPaint = Paint()..color = Colors.red;
    final observerX =
        center.dx + observerPosition * maxRadius * (1 - animationValue);

    canvas.drawCircle(Offset(observerX, center.dy), 10, observerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
