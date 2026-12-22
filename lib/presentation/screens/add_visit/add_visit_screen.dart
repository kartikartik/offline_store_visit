import 'package:flutter/material.dart';
import 'widgets/visit_form.dart';
class AddVisitScreen extends StatelessWidget {
  const AddVisitScreen({super.key});
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Add Visit')), body: const VisitForm());
}
