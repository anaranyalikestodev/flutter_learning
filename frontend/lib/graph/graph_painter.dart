import 'package:flutter/material.dart';
import 'graph_model.dart';

class GraphPainter extends CustomPainter {
  final TransportGraph graph;

  GraphPainter(this.graph);

  @override
  void paint(Canvas canvas, Size size) {
    //Paint for backbone lines
    final backbonePaint = Paint()
      ..color = Colors.black
      ..strokeWidth = 6;

    //Paint for branch lines
    final branchPaint = Paint()
      ..color = Colors.grey.shade700
      ..strokeWidth = 4;

    //Painr for nodes
    final nodePaint = Paint()..color = Colors.blue;

    //Draw all edges
    for (final edge in graph.edges) {
      final from = graph.nodes.firstWhere((n) => n.id == edge.from);
      final to = graph.nodes.firstWhere((n) => n.id == edge.to);
    
    //Use thicker line for backbone-backbone edges
    final paint=(from.type==NodeType.backbone && to.type==NodeType.backbone?backbonePaint:branchPaint);
    
    canvas.drawLine(from.position, to.position, paint);
    }

    //Draw all nodes as small circles
    for (final node in graph.nodes){
      canvas.drawCircle(node.position, 8, nodePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate)=>false;
}