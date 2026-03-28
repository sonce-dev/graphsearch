import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:graph_search/presentation/index/index_provider.dart';
import 'package:graph_search/presentation/widgets/input_field.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

class IndexBody extends StatelessWidget {
  const IndexBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<IndexProvider>(
      builder: (context, provider, _) {
        return ListView(
          children: [
            const SizedBox(height: 30),
            const Icon(LucideIcons.network, size: 100),
            InputField(
              controller: provider.name,
              label: "Emer",
              margin: const EdgeInsets.all(10).copyWith(left: 20, right: 20),
            ),
            InputField(
              controller: provider.surname,
              label: "Mbiemer",
              margin: const EdgeInsets.all(10).copyWith(left: 20, right: 20),
            ),
            InputField(
              controller: provider.birthdate,
              label: "VVVV-MM-DD",
              margin: const EdgeInsets.all(10).copyWith(left: 20, right: 20),
            ),
          ],
        );
      },
    );
  }
}
