import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class RelativesBody extends StatelessWidget {
  final List<String> relatives;
  const RelativesBody({super.key, required this.relatives});

  List<TableRow> rows() => [
        TableRow(
          decoration: const BoxDecoration(color: Colors.deepPurpleAccent),
          children: [
            TableCell(
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 25),
                padding: const EdgeInsets.all(16.0),
                child: const Text(
                  "Relatives",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        ...relatives.map((relative) {
          return TableRow(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                bottom: BorderSide(color: Colors.grey.shade300),
              ),
            ),
            children: [
              TableCell(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    relative,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Table(
          border: TableBorder(
            horizontalInside: BorderSide(
              color: Colors.purple.shade300,
              width: 3,
            ),
            verticalInside: BorderSide.none,
          ),
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          children: rows(),
        ),
      ),
    );
  }
}
