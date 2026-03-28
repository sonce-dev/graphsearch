import 'package:flutter/material.dart';
import 'package:graph_search/presentation/relatives/widgets/relatives_body.dart';

class RelativesView extends StatelessWidget {
  final List<String> relatives;
  const RelativesView(this.relatives, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Te afermit")),
      body: RelativesBody(relatives: relatives),
    );
  }
}
