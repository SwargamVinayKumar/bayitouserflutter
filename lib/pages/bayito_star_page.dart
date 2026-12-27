import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../components/empty_data_view_with_button.dart';
import '../components/star/star_widgets.dart';
import '../models/responseModels/star_response_model.dart';
import '../utils/custom_color.dart';
import '../view_models/auth_view_model.dart';
import '../view_models/star_view_model.dart';
import 'reservation_page.dart';
import 'sign_in_page.dart';
import 'star_stories_page.dart';

class BayitoStarPage extends StatefulWidget {
  const BayitoStarPage({super.key});

  @override
  State<BayitoStarPage> createState() => _BayitoStarPageState();
}

class _BayitoStarPageState extends State<BayitoStarPage> with TickerProviderStateMixin {
  final authViewModel = Get.put(AuthViewModel());
  final starViewModel = Get.put(StarViewModel());
  Worker? _authWorker;

  late final AnimationController _spin = AnimationController(vsync: this, duration: const Duration(seconds: 14))..repeat();
  late final AnimationController _twinkle = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  final _seeds = List.generate(16, (i) {
    final r = math.Random(i * 7 + 3);
    return Offset(r.nextDouble(), r.nextDouble());
  });

  @override
  void initState() {
    super.initState();
    if (authViewModel.userAuthenticated.value) starViewModel.fetch();
    _authWorker = ever<bool>(authViewModel.userAuthenticated, (v) {
      if (v) starViewModel.fetch();
    });
  }

  @override
  void dispose() {
    _spin.dispose();
    _twinkle.dispose();
    _authWorker?.dispose();
    super.dispose();
  }

  StarBrand? _brand(BayitoStarData d, String key) {
    for (final b in d.brands) {
      if (b.key == key) return b;
    }
    return null;
  }

  // ───────────── actions ─────────────
  Future<void> _onTierTap(BayitoStarData d, StarTier t) async {
    if (t.state == TierState.unlocked) {
      if (!d.enabled) {
        Get.snackbar('Paused', 'Rewards are paused for a short while. Your progress is safe.', snackPosition: SnackPosition.BOTTOM, backgroundColor: CustomColors.secondary, colorText: Colors.white);
        return;
      }
      final left = t.voucherCount - t.claimedCount;
      final keys = await showBrandPicker(
        context,
        title: 'Claim ${t.name}',
        subtitle: 'Pick where you want your ${left > 1 ? '$left vouchers' : 'voucher'} of ${rupee(t.voucherValue)} each.',
        brands: d.brands,
        voucherCount: left,
        voucherValue: t.voucherValue,
      );
      if (keys == null || !mounted) return;
      final ok = await starViewModel.claimTier(t.key, keys);
      if (ok && mounted) {
        showCelebration(context,
            title: 'You are a ${t.name}!',
            message: 'Your ${rupee(left * t.voucherValue)} in vouchers is on its way. We will notify you when the code is ready.',
            color: t.color);
      }
      return;
    }
    _showTierInfo(d, t);
  }

  Future<void> _claimOffer(BayitoStarData d, StarVoucher o) async {
    final brands = o.allowedBrands.isEmpty ? d.brands : d.brands.where((b) => o.allowedBrands.contains(b.key)).toList();
    if (brands.isEmpty) return;
    final keys = await showBrandPicker(context, title: o.title, subtitle: 'Pick a platform for your ${rupee(o.amount)} gift.', brands: brands, voucherCount: 1, voucherValue: o.amount);
    if (keys == null || keys.isEmpty || !mounted) return;
    final ok = await starViewModel.claimOffer(o.id, keys.first);
    if (ok && mounted) {
      showCelebration(context, title: 'Gift claimed!', message: 'Your ${rupee(o.amount)} voucher is on its way. We will notify you when it is ready.', color: CustomColors.orange);
    }
  }

  void _openStories() => Get.to(() => const StarStoriesPage());

  Future<void> _openLink(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  void _showTierInfo(BayitoStarData d, StarTier t) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
        padding: EdgeInsets.fromLTRB(24, 16, 24, 24 + MediaQuery.of(context).padding.bottom),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: CustomColors.darkGray, borderRadius: BorderRadius.circular(4))),
          const SizedBox(height: 18),
          StarShape(size: 70, gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color.lerp(t.color, Colors.white, 0.4)!, t.color])),
          const SizedBox(height: 12),
          Text(t.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: CustomColors.secondary)),
          if (t.tagline.isNotEmpty) Text(t.tagline, style: const TextStyle(color: CustomColors.midGray)),
          const SizedBox(height: 18),
          Row(children: [
            _infoBox('${t.stories}', 'stories needed'),
            _infoBox('${t.voucherCount} × ${rupee(t.voucherValue)}', 'vouchers'),
            _infoBox(rupee(t.totalValue), 'total value'),
          ]),
          const SizedBox(height: 16),
          Text(
            t.state == TierState.locked
                ? 'Post ${t.storiesLeft} more table ${t.storiesLeft == 1 ? 'story' : 'stories'} to unlock this level.'
                : t.state == TierState.claimed
                    ? 'Claimed! Bayito is preparing your gift card.'
                    : 'Delivered. Find the code under My vouchers.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, color: CustomColors.midBlack),
          ),
          if (t.state == TierState.locked) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  Get.to(() => const ReservationPage(showBackArrow: true));
                },
                icon: const Icon(Icons.rate_review_rounded),
                label: const Text('Rate tables from my bookings', style: TextStyle(fontWeight: FontWeight.w700)),
                style: OutlinedButton.styleFrom(foregroundColor: CustomColors.secondary, side: const BorderSide(color: CustomColors.secondary), padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
              ),
            ),
          ],
        ]),
      ),
    );
  }

  Widget _infoBox(String v, String l) => Expanded(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
          decoration: BoxDecoration(color: const Color(0xFFF4F7F5), borderRadius: BorderRadius.circular(14)),
          child: Column(children: [
            FittedBox(child: Text(v, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15, color: CustomColors.secondary))),
            const SizedBox(height: 2),
            Text(l, style: const TextStyle(fontSize: 11, color: CustomColors.midGray)),
          ]),
        ),
      );

  void _showHowItWorks(BayitoStarData? d) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (_) => Container(
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
        padding: EdgeInsets.fromLTRB(24, 16, 24, 24 + MediaQuery.of(context).padding.bottom),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: CustomColors.darkGray, borderRadius: BorderRadius.circular(4)))),
          const SizedBox(height: 18),
          const Text('How Bayito Star works', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: CustomColors.secondary)),
          const SizedBox(height: 14),
          _rule(Icons.event_seat_rounded, 'Book & visit', d?.requireBooking == false ? 'Book a table at any Bayito outlet.' : 'Book a table and check in at the outlet.'),
          _rule(Icons.star_rate_rounded, 'Rate the table', 'Give stars and write an honest review${(d?.minReviewLength ?? 0) > 0 ? ' (at least ${d!.minReviewLength} characters)' : ''}. Each table counts once.'),
          _rule(Icons.emoji_events_rounded, 'Unlock levels', 'Reach a level and claim gift vouchers on Amazon, Flipkart and more.'),
          _rule(Icons.card_giftcard_rounded, 'Get your code', 'Bayito sends your gift card code here. Tap to reveal and redeem.'),
          const SizedBox(height: 6),
          const Text('Fake or copied reviews do not count. Each level can be claimed once.', style: TextStyle(fontSize: 12, color: CustomColors.midGray)),
        ]),
      ),
    );
  }

  Widget _rule(IconData i, String t, String s) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(color: CustomColors.orange.withOpacity(0.14), borderRadius: BorderRadius.circular(12)),
            child: Icon(i, color: CustomColors.orange),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(t, style: const TextStyle(fontWeight: FontWeight.w800, color: CustomColors.secondary)),
              const SizedBox(height: 2),
              Text(s, style: const TextStyle(fontSize: 13, color: CustomColors.midBlack, height: 1.3)),
            ]),
          ),
        ]),
      );

  // ───────────── build ─────────────
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: CustomColors.darkBlack,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(child: AnimatedBuilder(animation: _twinkle, builder: (_, __) => CustomPaint(painter: SparklePainter(_twinkle.value, _seeds)))),
            Obx(() {
              if (!authViewModel.userAuthenticated.value) {
                return Center(
                  child: EmptyDataViewWithButton(
                    title: 'Become a Bayito Star',
                    message: 'Sign in to rate tables and earn gift vouchers.',
                    onClick: () => Get.offAll(() => const SignInPage()),
                  ),
                );
              }
              final d = starViewModel.data.value;
              if (d == null) {
                if (starViewModel.error.value.isNotEmpty && !starViewModel.loading.value) {
                  return _errorView(starViewModel.error.value);
                }
                return const Center(child: CircularProgressIndicator(color: CustomColors.secondary));
              }
              return RefreshIndicator(
                color: CustomColors.secondary,
                onRefresh: () => starViewModel.fetch(silent: true),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(child: _header(d)),
                    SliverPadding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      sliver: SliverToBoxAdapter(child: StarHero(data: d, onStoriesTap: _openStories)),
                    ),
                    if (!d.enabled)
                      SliverToBoxAdapter(
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: CustomColors.orange.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
                          child: const Text('Rewards are paused for a short while. Keep posting stories — your progress is saved.',
                              style: TextStyle(color: Color(0xFF8A4507), fontSize: 13, fontWeight: FontWeight.w600)),
                        ),
                      ),
                    if (d.offers.isNotEmpty) ...[
                      _section('Gifts for you', '${d.offers.length} waiting'),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 228,
                          child: ListView.builder(
                            padding: const EdgeInsets.only(left: 16, right: 4, bottom: 8),
                            scrollDirection: Axis.horizontal,
                            itemCount: d.offers.length,
                            itemBuilder: (_, i) => Obx(() => OfferCard(
                                  offer: d.offers[i],
                                  busy: starViewModel.busyKey.value == d.offers[i].id,
                                  onClaim: () => _claimOffer(d, d.offers[i]),
                                )),
                          ),
                        ),
                      ),
                    ],
                    _section('Your journey', '${d.counted} ${d.counted == 1 ? 'story' : 'stories'}'),
                    SliverPadding(
                      padding: const EdgeInsets.only(left: 8, right: 16),
                      sliver: SliverToBoxAdapter(
                        child: Obx(() => TierJourney(
                              tiers: d.tiers,
                              counted: d.counted,
                              busyKey: starViewModel.busyKey.value,
                              onTap: (t) => _onTierTap(d, t),
                            )),
                      ),
                    ),
                    SliverToBoxAdapter(child: _earnCard()),
                    _section('My vouchers', d.vouchers.isEmpty ? '' : '${d.vouchers.length}'),
                    if (d.vouchers.isEmpty)
                      SliverToBoxAdapter(child: _emptyVouchers())
                    else
                      SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (_, i) {
                              final v = d.vouchers[i];
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: VoucherTicket(
                                  voucher: v,
                                  brand: _brand(d, v.brandKey),
                                  onReveal: () => starViewModel.markSeen(v.id),
                                  onOpenLink: _openLink,
                                ),
                              );
                            },
                            childCount: d.vouchers.length,
                          ),
                        ),
                      ),
                    const SliverToBoxAdapter(child: SizedBox(height: 32)),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _header(BayitoStarData d) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 8, 14),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text(d.title, style: const TextStyle(color: CustomColors.white, fontSize: 24, fontWeight: FontWeight.w800)),
                const SizedBox(width: 6),
                const Icon(Icons.star_rounded, color: CustomColors.orange, size: 26),
              ]),
              if (d.subtitle.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(d.subtitle, style:  TextStyle(color: CustomColors.white.withOpacity(0.5), fontSize: 12.5, height: 1.3)),
                ),
            ]),
          ),
          IconButton(onPressed: () => _showHowItWorks(d), icon:  Icon(Icons.info_outline_rounded, color: CustomColors.white.withOpacity(0.5))),
        ]),
      );

  Widget _section(String title, String trailing) => SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 10),
          child: Row(children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: CustomColors.white)),
            const Spacer(),
            if (trailing.isNotEmpty) Text(trailing, style: const TextStyle(fontSize: 12, color: CustomColors.white, fontWeight: FontWeight.w600)),
          ]),
        ),
      );

  Widget _earnCard() => Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => Get.to(() => const ReservationPage(showBackArrow: true)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(gradient: const LinearGradient(colors: [starGold, CustomColors.orange]), borderRadius: BorderRadius.circular(14)),
                  child: const Icon(Icons.rate_review_rounded, color: Colors.white),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Write your next story', style: TextStyle(fontWeight: FontWeight.w800, color: CustomColors.secondary, fontSize: 15)),
                    SizedBox(height: 2),
                    Text('Rate a table from your past bookings', style: TextStyle(fontSize: 12, color: CustomColors.midGray)),
                  ]),
                ),
                const Icon(Icons.chevron_right_rounded, color: CustomColors.secondary),
              ]),
            ),
          ),
        ),
      );

  Widget _emptyVouchers() => Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: CustomColors.gray)),
        child: const Column(children: [
          Icon(Icons.redeem_rounded, color: CustomColors.darkGray, size: 40),
          SizedBox(height: 8),
          Text('No vouchers yet', style: TextStyle(fontWeight: FontWeight.w800, color: CustomColors.secondary)),
          SizedBox(height: 4),
          Text('Unlock your first level and your gift cards will appear here.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: CustomColors.midGray)),
        ]),
      );

  Widget _errorView(String e) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.cloud_off_rounded, size: 48, color: CustomColors.darkGray),
            const SizedBox(height: 12),
            Text(e, textAlign: TextAlign.center, style: const TextStyle(color: CustomColors.midBlack)),
            const SizedBox(height: 12),
            TextButton(onPressed: () => starViewModel.fetch(), child: const Text('Try again', style: TextStyle(color: CustomColors.secondary, fontWeight: FontWeight.w700))),
          ]),
        ),
      );
}
