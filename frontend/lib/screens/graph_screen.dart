import 'package:flutter/material.dart';
import '../graph/graph_painter.dart';
import '../graph/sample_graph.dart';

class GraphScreen extends StatelessWidget {
  const GraphScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomPaint(
          size: const Size(600, 600),
          painter: GraphPainter(sampleGraph),
        ),
      ),
    );
  }
}
