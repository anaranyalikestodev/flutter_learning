import 'package:flutter/material.dart';

//Different types of nodes in our graph
enum NodeType{
  backbone, //main  line
  branch, //seconmary lines
  mesh //small interconnections
}

//Represents a single node
class GraphNode{
  final String id; //unique identifier
  final String label; //visible name
  final NodeType type; //backbone/branch/mesh
  final Offset position; //where to draw on the canvas
  
  const GraphNode({
    required this.id,
    required this.label,
    required this.type,
    required this.position,
  });
}

//Represents a conection(edge) between 2 nodes
class GraphEdge{
  final String id; //unique edge id
  final String from; //Id of starting node
  final String to; //ID of ending node

  const GraphEdge({
    required this.id,
    required this.from,
    required this.to,
  });
}

//Full graph with all nodes and edges
class TransportGraph{
  final List<GraphNode> nodes;
  final List<GraphEdge> edges;

  const TransportGraph({
    required this.nodes,
    required this.edges,
  });

}