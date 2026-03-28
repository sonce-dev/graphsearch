import 'package:flutter/material.dart';
import 'package:graph_search/presentation/index/index_provider.dart';
import 'package:graph_search/presentation/relatives/relatives_page.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

class IndexFloatingButton extends StatelessWidget {
  const IndexFloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<IndexProvider>(
      builder: (context, provider, _) {
        return FloatingActionButton.extended(
          onPressed: switch (provider.loading) {
            true => null,
            _ => () {
                provider.getFamilyTree(context).then(
                      (value) => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RelativesPage(
                            relatives: provider.familyTree,
                          ),
                        ),
                      ),
                    );
              }
          },
          label: switch (provider.loading) {
            true => const Text("Loading Family Tree"),
            _ => const Text("Search"),
          },
          icon: switch (provider.loading) {
            true => const CircularProgressIndicator(),
            _ => const Icon(LucideIcons.search),
          },
        );
      },
    );
  }
}
