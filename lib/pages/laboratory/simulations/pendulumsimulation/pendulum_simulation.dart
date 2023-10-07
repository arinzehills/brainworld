import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'dart:math';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pendulum Simulation',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PendulumSimulation(),
    );
  }
}

class PendulumSimulation extends StatefulWidget {
  @override
  _PendulumSimulationState createState() => _PendulumSimulationState();
}

class _PendulumSimulationState extends State<PendulumSimulation>
    with TickerProviderStateMixin {
  double angle = pi / 4; // Initial angle in radians
  double angularVelocity = 0.0;
  double damping = 0.98; // Damping factor for energy loss

  late AnimationController controller;
  late SpringSimulation simulation;

  @override
  void initState() {
    super.initState();

    controller = AnimationController.unbounded(
      vsync: this,
      // lowerBound: double.negativeInfinity,
      // upperBound: double.infinity,
    );

    simulation = SpringSimulation(
      SpringDescription(
        mass: 1,
        stiffness: 100,
        damping: 0.5,
      ),
      angle, // Starting position
      angle, // Ending position
      0, // Initial velocity
    );

    controller.animateWith(simulation);

    controller.addListener(() {
      setState(() {
        angularVelocity += controller.velocity * 0.001;
        angularVelocity *= damping;
        angle += angularVelocity;
      });
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Pendulum Simulation'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Container(
              width: 200,
              height: 400,
              child: CustomPaint(
                painter: PendulumPainter(angle),
              ),
            ),
            SizedBox(height: 20),
            Text(
              'Angle: ${angle.toStringAsFixed(2)} radians',
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}

class PendulumPainter extends CustomPainter {
  final double angle;

  PendulumPainter(this.angle);

  @override
  void paint(Canvas canvas, Size size) {
    final pivot = Offset(size.width / 2, 100);
    final pendulumLength = 150.0;
    final pendulumX = pivot.dx + pendulumLength * sin(angle);
    final pendulumY = pivot.dy + pendulumLength * cos(angle);

    final pendulumPaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 4.0;

    canvas.drawLine(pivot, Offset(pendulumX, pendulumY), pendulumPaint);
    canvas.drawCircle(pivot, 5, Paint()..color = Colors.red);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
