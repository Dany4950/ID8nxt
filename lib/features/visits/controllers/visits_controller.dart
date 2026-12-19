import 'package:get/get.dart';
import '../data/visit_repository.dart';
import '../models/visit.dart';

class VisitsController extends GetxController {
  VisitsController(this.repository);
  final VisitRepository repository;
  final visits = <Visit>[].obs;
  final syncing = false.obs;
  @override
  void onInit() { super.onInit(); visits.assignAll(repository.load()); }
  List<Visit> get today => visits.where((v) { final n=DateTime.now(); return v.createdAt.year==n.year && v.createdAt.month==n.month && v.createdAt.day==n.day; }).toList()..sort((a,b)=>b.createdAt.compareTo(a.createdAt));
  Future<void> add(String shop, String outcome, String note) async {
    final v=Visit(id:DateTime.now().microsecondsSinceEpoch.toString(),shopName:shop.trim(),outcome:outcome,note:note.trim(),createdAt:DateTime.now());
    visits.add(v); await _persist(); await retry(v);
  }
  Future<void> retry(Visit v) async {
    if (v.synced || syncing.value) return;
    syncing.value=true; v.attempts++;
    try { v.synced=await repository.sync(v); } finally { syncing.value=false; await _persist(); }
  }
  Future<void> retryPending() async { for(final v in visits.where((v)=>!v.synced).toList()) await retry(v); }
  Future<void> _persist() async { visits.refresh(); await repository.save(visits); }
}
