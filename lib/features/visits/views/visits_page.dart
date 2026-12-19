import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/visits_controller.dart';
import '../models/visit.dart';
import 'visit_form_page.dart';

const _ink = Color(0xff193b35);
const _green = Color(0xff176b59);
const _paper = Color(0xfff5f7f3);

class VisitsPage extends GetView<VisitsController> {
  const VisitsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: _paper,
        body: SafeArea(
          child: Obx(() {
            final items = controller.today;
            final synced = items.where((v) => v.synced).length;
            return CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(22, 18, 22, 0),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(color: const Color(0xffe0eee6), borderRadius: BorderRadius.circular(15)),
                            child: const Icon(Icons.route_rounded, color: _green),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text('FIELD NOTES', style: TextStyle(color: _green, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.5)),
                            Text('Your route, captured.', style: TextStyle(color: _ink, fontSize: 16, fontWeight: FontWeight.w700)),
                          ])),
                          IconButton.filledTonal(tooltip: 'Retry pending syncs', onPressed: controller.retryPending, icon: const Icon(Icons.sync_rounded)),
                        ]),
                        const SizedBox(height: 28),
                        Text(_dateLabel(), style: const TextStyle(color: _green, fontSize: 13, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 5),
                        const Text('Today’s visits', style: TextStyle(color: _ink, fontSize: 30, fontWeight: FontWeight.w800, letterSpacing: -1)),
                        const SizedBox(height: 18),
                        _SummaryCard(total: items.length, synced: synced),
                        const SizedBox(height: 25),
                        Row(children: [
                          const Expanded(child: Text('VISIT LOG', style: TextStyle(color: Color(0xff71817b), fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1.4))),
                          Text('${items.length} ${items.length == 1 ? 'STOP' : 'STOPS'}', style: const TextStyle(color: _green, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 1)),
                        ]),
                        const SizedBox(height: 10),
                      ],
                    ),
                  ),
                ),
                if (items.isEmpty)
                  SliverFillRemaining(hasScrollBody: false, child: Center(child: Padding(padding: const EdgeInsets.only(bottom: 70), child: Column(mainAxisSize: MainAxisSize.min, children: [
                    Container(width: 76, height: 76, decoration: BoxDecoration(color: const Color(0xffe7eee8), borderRadius: BorderRadius.circular(25)), child: const Icon(Icons.store_mall_directory_outlined, size: 35, color: _green)),
                    const SizedBox(height: 17), const Text('A fresh page', style: TextStyle(color: _ink, fontSize: 19, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6), const Text('Your shop visits will show up here.', style: TextStyle(color: Color(0xff71817b))),
                  ]))))
                else
                  SliverPadding(padding: const EdgeInsets.fromLTRB(18, 0, 18, 110), sliver: SliverList(delegate: SliverChildBuilderDelegate((context, index) => _VisitCard(visit: items[index]), childCount: items.length))),
              ],
            );
          }),
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: _green,
          foregroundColor: Colors.white,
          elevation: 3,
          onPressed: () => Get.to(() => const VisitFormPage()),
          icon: const Icon(Icons.add_rounded),
          label: const Text('Log a visit', style: TextStyle(fontWeight: FontWeight.w700)),
        ),
      );

  String _dateLabel() {
    final n = DateTime.now();
    const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
    const months = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    return '${days[n.weekday - 1]}, ${months[n.month - 1]} ${n.day}';
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.total, required this.synced});
  final int total, synced;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(gradient: const LinearGradient(colors: [_green, Color(0xff245448)], begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: BorderRadius.circular(23), boxShadow: [BoxShadow(color: _green.withValues(alpha: .18), blurRadius: 20, offset: const Offset(0, 9))]),
        child: Row(children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('STOPS MADE', style: TextStyle(color: Color(0xffc7ddd2), fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.4)), const SizedBox(height: 5), Text('$total', style: const TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.w800, height: 1.1)), const SizedBox(height: 10), Row(children: [const Icon(Icons.cloud_done_rounded, color: Color(0xffb9e5c9), size: 16), const SizedBox(width: 6), Text('$synced of $total synced', style: const TextStyle(color: Color(0xffe0eee6), fontSize: 12, fontWeight: FontWeight.w600))])])),
          Container(width: 62, height: 62, decoration: BoxDecoration(color: Colors.white.withOpacity(.12), shape: BoxShape.circle), child: const Icon(Icons.location_on_rounded, size: 30, color: Colors.white)),
        ]),
      );
}

class _VisitCard extends GetView<VisitsController> {
  const _VisitCard({required this.visit});
  final Visit visit;
  @override
  Widget build(BuildContext context) {
    final time = TimeOfDay.fromDateTime(visit.createdAt).format(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), border: Border.all(color: const Color(0xffe8ece8)), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: .025), blurRadius: 10, offset: const Offset(0, 3))]),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: visit.synced ? null : () => controller.retry(visit),
        child: Padding(padding: const EdgeInsets.all(15), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(width: 44, height: 44, decoration: BoxDecoration(color: const Color(0xffeef4ef), borderRadius: BorderRadius.circular(14)), child: const Icon(Icons.storefront_rounded, color: _green, size: 22)),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [Expanded(child: Text(visit.shopName, style: const TextStyle(color: _ink, fontSize: 15, fontWeight: FontWeight.w700))), Text(time, style: const TextStyle(color: Color(0xff89958f), fontSize: 11))]),
            const SizedBox(height: 6),
            Text(visit.outcome, style: const TextStyle(color: Color(0xff52645d), fontSize: 13, fontWeight: FontWeight.w500)),
            if (visit.note.isNotEmpty) ...[const SizedBox(height: 5), Text(visit.note, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Color(0xff7a8882), fontSize: 12, height: 1.35))],
            const SizedBox(height: 9),
            _SyncLabel(visit: visit),
          ])),
        ])),
      ),
    );
  }
}

class _SyncLabel extends StatelessWidget {
  const _SyncLabel({required this.visit});
  final Visit visit;
  @override
  Widget build(BuildContext context) {
    final color = visit.synced ? const Color(0xff28734f) : const Color(0xffa46c16);
    return Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: visit.synced ? const Color(0xffeaf5ed) : const Color(0xfffff4df), borderRadius: BorderRadius.circular(20)), child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(visit.synced ? Icons.cloud_done_rounded : Icons.cloud_upload_outlined, size: 13, color: color), const SizedBox(width: 4), Text(visit.synced ? 'Synced' : 'Pending · tap to retry', style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w700))]));
  }
}
