import 'package:flutter/material.dart';
import 'package:graph_search/presentation/relatives/relatives_view.dart';

class RelativesPage extends StatelessWidget {
  final List<String> relatives;
  const RelativesPage({super.key, required this.relatives});

  @override
  Widget build(BuildContext context) {
    return RelativesView(relatives);
  }
}
