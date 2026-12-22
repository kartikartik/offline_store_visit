import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import '../../../../presentation/controllers/visit_cubit.dart';

const visitOutcomes = [
  'Successful',
  'Shop Closed',
  'Owner Not Available',
  'Follow-up Required',
  'Not Interested'
];

class VisitForm extends StatefulWidget {
  const VisitForm({super.key});
  @override
  State<VisitForm> createState() => _VisitFormState();
}

class _VisitFormState extends State<VisitForm> {
  final _formKey = GlobalKey<FormState>();
  final _shop = TextEditingController();
  final _note = TextEditingController();
  String _outcome = visitOutcomes.first;
  bool _saving = false;
  @override
  void dispose() {
    _shop.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await context
          .read<VisitCubit>()
          .add(_shop.text.trim(), _outcome, _note.text.trim());
      if (mounted) Navigator.pop(context);
    } catch (error, stackTrace) {
      // Keep the visit on the form so the agent can retry, and retain the
      // concrete SQLite/plugin error in the debug console for diagnosis.
      debugPrint('Visit save failed: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('Could not save locally: $error')));
      }
    }
  }

  @override
  Widget build(BuildContext context) => Form(
      key: _formKey,
      child: ListView(padding: const EdgeInsets.all(20), children: [
        TextFormField(
            controller: _shop,
            maxLength: 100,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
                labelText: 'Shop name', border: OutlineInputBorder()),
            validator: (v) => v == null || v.trim().length < 2
                ? 'Enter at least 2 characters'
                : null),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
            value: _outcome,
            decoration: const InputDecoration(
                labelText: 'Visit outcome', border: OutlineInputBorder()),
            items: visitOutcomes
                .map((o) => DropdownMenuItem(value: o, child: Text(o)))
                .toList(),
            onChanged: (v) => setState(() => _outcome = v!),
            validator: (v) => v == null ? 'Choose an outcome' : null),
        const SizedBox(height: 16),
        TextFormField(
            controller: _note,
            maxLength: 500,
            maxLines: 4,
            decoration: const InputDecoration(
                labelText: 'Visit note (optional)',
                alignLabelWithHint: true,
                border: OutlineInputBorder())),
        const SizedBox(height: 18),
        FilledButton.icon(
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.save_outlined),
            label: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(_saving ? 'Saving…' : 'Save Visit'))),
      ]));
}
