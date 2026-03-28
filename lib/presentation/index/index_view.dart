import 'package:flutter/material.dart';
import 'package:graph_search/presentation/index/widgets/index_body.dart';
import 'package:graph_search/presentation/index/widgets/index_floating_button.dart';

class IndexView extends StatelessWidget {
  const IndexView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Faqja Kryesore")),
      body: const IndexBody(),
      floatingActionButton: const IndexFloatingButton(),
    );
  }
}
