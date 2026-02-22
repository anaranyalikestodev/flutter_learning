import 'dart:ui';
import 'graph_model.dart';

final double backboneX = 300;
final double backboneTopY = 0;
final double backboneBottomY = 200;

// Backbone nodes
final topNode = GraphNode(
  id: 'top',
  label: 'Top',
  type: NodeType.backbone,
  position: Offset(backboneX, backboneTopY),
);

final bottomNode = GraphNode(
  id: 'bottom',
  label: 'Bottom',
  type: NodeType.backbone,
  position: Offset(backboneX, backboneBottomY),
);

// Branch nodes (start and end points)
final branch1Start = GraphNode(
  id: 'br1_start',
  label: 'Branch1 Start',
  type: NodeType.branch,
  position: Offset(backboneX, 10), // attach to backbone at Y=10
);

final branch1End = GraphNode(
  id: 'br1_end',
  label: 'Branch1 End',
  type: NodeType.branch,
  position: Offset(backboneX - 100, 50), // extends left for 100px
);

final branch2Start = GraphNode(
  id: 'br2_start',
  label: 'Branch2 Start',
  type: NodeType.branch,
  position: Offset(backboneX, 25),
);

final branch2End = GraphNode(
  id: 'br2_end',
  label: 'Branch2 End',
  type: NodeType.branch,
  position: Offset(backboneX - 100, 65),
);

// Combine all nodes
final nodes = [
  topNode,
  bottomNode,
  branch1Start,
  branch1End,
  branch2Start,
  branch2End,
];

// Edges
final edges = [
  GraphEdge(id: 'e_backbone', from: 'top', to: 'bottom'), // vertical backbone
  GraphEdge(id: 'e_br1', from: 'br1_start', to: 'br1_end'), // branch 1
  GraphEdge(id: 'e_br2', from: 'br2_start', to: 'br2_end'), // branch 2
];

// Complete graph
final TransportGraph sampleGraph = TransportGraph(
  nodes: nodes,
  edges: edges,
);
