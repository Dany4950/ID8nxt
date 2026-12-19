import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/visits_controller.dart';

const _ink = Color(0xff193b35);
const _green = Color(0xff176b59);

class VisitFormPage extends StatefulWidget {
  const VisitFormPage({super.key});
  @override
  State<VisitFormPage> createState() => _VisitFormPageState();
}

class _VisitFormPageState extends State<VisitFormPage> {
  final form = GlobalKey<FormState>();
  final shop = TextEditingController();
  final note = TextEditingController();
  String outcome = 'Interested';
  bool saving = false;

  @override
  void dispose() { shop.dispose(); note.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xfff5f7f3),
        appBar: AppBar(backgroundColor: const Color(0xfff5f7f3), title: const Text('New visit', style: TextStyle(color: _ink, fontWeight: FontWeight.w700)), leading: IconButton(onPressed: Get.back, icon: const Icon(Icons.arrow_back_rounded, color: _ink))),
        body: Form(key: form, child: ListView(padding: const EdgeInsets.fromLTRB(20, 12, 20, 28), children: [
          Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xffe6f0e9), borderRadius: BorderRadius.circular(22)), child: const Row(children: [Icon(Icons.edit_location_alt_rounded, color: _green, size: 27), SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Capture the conversation', style: TextStyle(color: _ink, fontWeight: FontWeight.w700, fontSize: 16)), SizedBox(height: 4), Text('Your visit is saved on this phone, even offline.', style: TextStyle(color: Color(0xff5f756b), fontSize: 12))]))])),
          const SizedBox(height: 26),
          const _FieldLabel('SHOP NAME'),
          const SizedBox(height: 8),
          TextFormField(controller: shop, decoration: _decoration('e.g. Green Corner Store', Icons.storefront_rounded), textCapitalization: TextCapitalization.words, validator: (v) => v == null || v.trim().isEmpty ? 'Enter the shop name' : null),
          const SizedBox(height: 23),
          const _FieldLabel('OUTCOME'),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(value: outcome, decoration: _decoration('Select outcome', Icons.check_circle_outline_rounded), items: const ['Interested', 'Order placed', 'Follow up', 'Not interested', 'Closed'].map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(), onChanged: (v) => setState(() => outcome = v!)),
          const SizedBox(height: 23),
          const _FieldLabel('NOTE  ·  OPTIONAL'),
          const SizedBox(height: 8),
          TextFormField(controller: note, decoration: _decoration('Add a useful detail…', Icons.notes_rounded).copyWith(alignLabelWithHint: true), maxLines: 4, textCapitalization: TextCapitalization.sentences),
          const SizedBox(height: 28),
          SizedBox(height: 54, child: FilledButton.icon(onPressed: saving ? null : _save, style: FilledButton.styleFrom(backgroundColor: _green, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))), icon: saving ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)) : const Icon(Icons.check_rounded), label: Text(saving ? 'Saving visit…' : 'Save visit', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)))),
        ])),
      );

  InputDecoration _decoration(String hint, IconData icon) => InputDecoration(hintText: hint, prefixIcon: Icon(icon, color: const Color(0xff82918a), size: 21), filled: true, fillColor: Colors.white, contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 17), border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xffe4eae5))), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Color(0xffe4eae5))), focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: _green, width: 1.5)), errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: const BorderSide(color: Colors.redAccent)));

  Future<void> _save() async {
    if (!form.currentState!.validate()) return;
    setState(() => saving = true);
    await Get.find<VisitsController>().add(shop.text, outcome, note.text);
    if (mounted) Get.back();
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => Text(label, style: const TextStyle(color: Color(0xff71817b), fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.3));
}
