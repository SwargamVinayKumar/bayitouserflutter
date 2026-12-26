import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../components/star/star_widgets.dart';
import '../models/responseModels/star_response_model.dart';
import '../utils/custom_color.dart';
import '../view_models/star_view_model.dart';

/// Every table story the user posted, and whether it counts for Bayito Star.
class StarStoriesPage extends StatefulWidget {
  const StarStoriesPage({super.key});

  @override
  State<StarStoriesPage> createState() => _StarStoriesPageState();
}

class _StarStoriesPageState extends State<StarStoriesPage> {
  final starViewModel = Get.put(StarViewModel());
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    starViewModel.fetchStories(refresh: true);
    _scroll.addListener(() {
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) starViewModel.fetchStories();
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = starViewModel.data.value;
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F8F7),
        elevation: 0,
        foregroundColor: CustomColors.secondary,
        title: const Text('My stories', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: Obx(() {
        final list = starViewModel.stories;
        if (list.isEmpty && starViewModel.storiesLoading.value) {
          return const Center(child: CircularProgressIndicator(color: CustomColors.secondary));
        }
        return RefreshIndicator(
          color: CustomColors.secondary,
          onRefresh: () => starViewModel.fetchStories(refresh: true),
          child: ListView.builder(
            controller: _scroll,
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
            itemCount: list.length + 1,
            itemBuilder: (_, i) {
              if (i == 0) return _summary(d);
              return _storyCard(list[i - 1]);
            },
          ),
        );
      }),
    );
  }

  Widget _summary(BayitoStarData? d) => Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(colors: [Color(0xFF0B5A40), CustomColors.secondary]),
        ),
        child: Row(children: [
          const StarShape(size: 48, gradient: LinearGradient(colors: [Color(0xFFFFD77A), CustomColors.orange])),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${d?.counted ?? 0} stories count', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 2),
              Text(
                'A story counts when you rate a table${d?.requireBooking == true ? ' you visited' : ''}${(d?.minReviewLength ?? 0) > 0 ? ' and write ${d!.minReviewLength}+ characters' : ''}.',
                style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 12, height: 1.3),
              ),
            ]),
          ),
        ]),
      );

  Widget _storyCard(StarStory s) => Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: s.counted ? const Color(0xFF4FB286).withOpacity(0.4) : CustomColors.gray),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(
              child: Text('${s.outletName.isEmpty ? 'Outlet' : s.outletName}${s.tableNumber.isNotEmpty ? ' · Table ${s.tableNumber}' : ''}',
                  maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w800, color: CustomColors.secondary)),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: s.counted ? const Color(0xFF4FB286).withOpacity(0.15) : CustomColors.orange.withOpacity(0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(s.counted ? '★ Counts' : 'Not yet',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: s.counted ? const Color(0xFF1E7A57) : const Color(0xFFA8540D))),
            ),
          ]),
          const SizedBox(height: 4),
          Row(children: [
            for (int i = 0; i < 5; i++) Icon(Icons.star_rounded, size: 16, color: i < s.rating ? CustomColors.orange : CustomColors.darkGray),
            const SizedBox(width: 6),
            if (s.createdAt != null) Text(DateFormat('d MMM yyyy').format(s.createdAt!), style: const TextStyle(fontSize: 11, color: CustomColors.midGray)),
          ]),
          if (s.review.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(s.review, style: const TextStyle(fontSize: 13, color: CustomColors.midBlack, height: 1.35)),
          ],
          if (!s.counted && s.reasonText.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.info_outline_rounded, size: 14, color: Color(0xFFA8540D)),
              const SizedBox(width: 4),
              Expanded(child: Text(s.reasonText, style: const TextStyle(fontSize: 12, color: Color(0xFFA8540D), fontWeight: FontWeight.w600))),
            ]),
          ],
        ]),
      );
}
