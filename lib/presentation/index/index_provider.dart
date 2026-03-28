import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class IndexProvider extends ChangeNotifier {
  final name = TextEditingController();
  final surname = TextEditingController();
  final birthdate = TextEditingController();
  List<String> familyTree = [];

  bool loading = false;
  void setLoading(bool newVal) {
    loading = newVal;
    notifyListeners();
  }

  Future<void> getFamilyTree(BuildContext context) async {
    setLoading(true);
    final url = Uri.parse("https://sony-iq3r4kjkja-ew.a.run.app/people");
    final headers = {
      "name": name.text.toUpperCase(),
      "surname": surname.text.toUpperCase(),
      "birthdate": birthdate.text,
    };
    final response = await http.get(url, headers: headers);

    familyTree = List<String>.from(jsonDecode(response.body));
    print(familyTree);

    setLoading(false);
  }

  @override
  void dispose() {
    name.dispose();
    surname.dispose();

    super.dispose();
  }
}
