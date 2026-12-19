import 'dart:math';
import 'package:get_storage/get_storage.dart';
import '../models/visit.dart';

class VisitRepository {
  VisitRepository(this.box, {Future<bool> Function(Visit)? syncEndpoint, List<Visit> Function()? loadVisits, Future<void> Function(List<Visit>)? saveVisits})
      : _syncEndpoint = syncEndpoint, _loadVisits = loadVisits, _saveVisits = saveVisits;
  final GetStorage? box;
  final Future<bool> Function(Visit)? _syncEndpoint;
  final List<Visit> Function()? _loadVisits;
  final Future<void> Function(List<Visit>)? _saveVisits;
  List<Visit> load() => _loadVisits?.call() ?? ((box!.read<List>('visits') ?? []).cast<dynamic>()).map((e) => Visit.fromJson(Map<String,dynamic>.from(e))).toList();
  Future<void> save(List<Visit> visits) => _saveVisits?.call(visits) ?? box!.write('visits', visits.map((v)=>v.toJson()).toList());
  Future<bool> sync(Visit visit) async {
    if (_syncEndpoint != null) return _syncEndpoint(visit);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    // Simulated endpoint: intermittent failures exercise offline retry behavior.
    return Random().nextInt(4) != 0;
  }
}
