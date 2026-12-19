import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:field_visits/features/visits/controllers/visits_controller.dart';
import 'package:field_visits/features/visits/data/visit_repository.dart';
import 'package:field_visits/features/visits/models/visit.dart';
import 'package:field_visits/features/visits/views/visits_page.dart';

void main() {
  tearDown(() => Get.reset());

  test('failed sync remains pending and retry marks visit synced', () async {
    var requests = 0;
    final repository = VisitRepository(
      null,
      syncEndpoint: (_) async => ++requests > 1,
      loadVisits: () => [],
      saveVisits: (_) async {},
    );
    final controller = VisitsController(repository);
    controller.onInit();

    // Insert directly to isolate retry behavior from add's automatic first attempt.
    final visit = Visit(
      id: 'visit-1', shopName: 'Corner Shop', outcome: 'Interested', note: '',
      createdAt: DateTime.now(),
    );
    controller.visits.add(visit);
    await controller.retry(visit);
    expect(visit.synced, isFalse);
    expect(visit.attempts, 1);

    await controller.retryPending();
    expect(visit.synced, isTrue);
    expect(visit.attempts, 2);
    expect(requests, 2);
  });

  testWidgets('today visit tile displays shop, outcome, and synced state', (tester) async {
    final controller = VisitsController(VisitRepository(
      null,
      syncEndpoint: (_) async => true,
      loadVisits: () => [],
      saveVisits: (_) async {},
    ));
    controller.onInit();
    controller.visits.add(Visit(
      id: 'visit-2', shopName: 'Maple Market', outcome: 'Order placed',
      note: 'Restock next week', createdAt: DateTime.now(), synced: true,
    ));
    Get.put<VisitsController>(controller);

    await tester.pumpWidget(const GetMaterialApp(home: VisitsPage()));
    expect(find.text('Maple Market'), findsOneWidget);
    expect(find.textContaining('Order placed'), findsOneWidget);
    expect(find.text('Synced'), findsOneWidget);
    expect(find.text('Restock next week'), findsOneWidget);
  });
}
