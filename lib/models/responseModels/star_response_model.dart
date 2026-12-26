// Bayito Star models — plain Dart (no build_runner needed).
import 'package:flutter/material.dart';

double _d(dynamic v) => v is num ? v.toDouble() : double.tryParse('${v ?? ''}') ?? 0;
int _i(dynamic v) => v is num ? v.toInt() : int.tryParse('${v ?? ''}') ?? 0;
String _s(dynamic v) => v == null ? '' : '$v';
DateTime? _dt(dynamic v) => v == null ? null : DateTime.tryParse('$v')?.toLocal();
List<String> _sl(dynamic v) => v is List ? v.map((e) => '$e').toList() : <String>[];

Color colorFromHex(String hex, {Color fallback = const Color(0xfffa943f)}) {
  final h = hex.replaceAll('#', '').trim();
  if (h.length != 6) return fallback;
  final v = int.tryParse(h, radix: 16);
  return v == null ? fallback : Color(0xFF000000 | v);
}

/// locked → unlocked (can claim) → claimed (admin is sending) → fulfilled (delivered)
enum TierState { locked, unlocked, claimed, fulfilled }

class StarTier {
  final String key, name, tagline;
  final Color color;
  final int stories, voucherCount, claimedCount, storiesLeft;
  final double voucherValue, totalValue, progress;
  final TierState state;

  StarTier({
    required this.key, required this.name, required this.tagline, required this.color,
    required this.stories, required this.voucherCount, required this.claimedCount, required this.storiesLeft,
    required this.voucherValue, required this.totalValue, required this.progress, required this.state,
  });

  factory StarTier.fromJson(Map<String, dynamic> j) => StarTier(
        key: _s(j['key']), name: _s(j['name']), tagline: _s(j['tagline']),
        color: colorFromHex(_s(j['color'])),
        stories: _i(j['stories']), voucherCount: _i(j['voucherCount']), claimedCount: _i(j['claimedCount']),
        storiesLeft: _i(j['storiesLeft']), voucherValue: _d(j['voucherValue']), totalValue: _d(j['totalValue']),
        progress: _d(j['progress']).clamp(0, 1).toDouble(),
        state: TierState.values.firstWhere((e) => e.name == _s(j['state']), orElse: () => TierState.locked),
      );
}

class StarBrand {
  final String key, name, logo;
  StarBrand({required this.key, required this.name, required this.logo});
  factory StarBrand.fromJson(Map<String, dynamic> j) => StarBrand(key: _s(j['key']), name: _s(j['name']), logo: _s(j['logo']));
}

class StarVoucher {
  final String id, voucherNumber, source, tierKey, tierName, title, message, brandKey, brandName, status, rejectReason;
  final String code, pin, redeemLink;
  final int slot;
  final double amount;
  final List<String> allowedBrands;
  final DateTime? offerExpiresAt, claimedAt, fulfilledAt, codeExpiresAt, createdAt;
  final bool seen;

  StarVoucher({
    required this.id, required this.voucherNumber, required this.source, required this.tierKey, required this.tierName,
    required this.title, required this.message, required this.brandKey, required this.brandName, required this.status,
    required this.rejectReason, required this.code, required this.pin, required this.redeemLink, required this.slot,
    required this.amount, required this.allowedBrands, this.offerExpiresAt, this.claimedAt, this.fulfilledAt,
    this.codeExpiresAt, this.createdAt, required this.seen,
  });

  bool get isDelivered => status == 'fulfilled';
  bool get hasSecret => code.isNotEmpty || redeemLink.isNotEmpty;

  factory StarVoucher.fromJson(Map<String, dynamic> j) => StarVoucher(
        id: _s(j['id']), voucherNumber: _s(j['voucherNumber']), source: _s(j['source']), tierKey: _s(j['tierKey']),
        tierName: _s(j['tierName']), title: _s(j['title']), message: _s(j['message']), brandKey: _s(j['brandKey']),
        brandName: _s(j['brandName']), status: _s(j['status']), rejectReason: _s(j['rejectReason']),
        code: _s(j['code']), pin: _s(j['pin']), redeemLink: _s(j['redeemLink']), slot: _i(j['slot']),
        amount: _d(j['amount']), allowedBrands: _sl(j['allowedBrands']),
        offerExpiresAt: _dt(j['offerExpiresAt']), claimedAt: _dt(j['claimedAt']), fulfilledAt: _dt(j['fulfilledAt']),
        codeExpiresAt: _dt(j['codeExpiresAt']), createdAt: _dt(j['createdAt']), seen: j['seen'] == true,
      );
}

class BayitoStarData {
  final bool enabled, requireBooking;
  final String title, subtitle;
  final int minReviewLength, counted, totalStories, pendingStories, readyToClaim;
  final String? currentTierName, nextTierName;
  final Color? currentTierColor, nextTierColor;
  final int nextTierStories, nextTierStoriesLeft;
  final double nextTierValue, levelProgress, totalEarned;
  final List<StarTier> tiers;
  final List<StarBrand> brands;
  final List<StarVoucher> offers, vouchers;

  BayitoStarData({
    required this.enabled, required this.requireBooking, required this.title, required this.subtitle,
    required this.minReviewLength, required this.counted, required this.totalStories, required this.pendingStories,
    required this.readyToClaim, this.currentTierName, this.nextTierName, this.currentTierColor, this.nextTierColor,
    required this.nextTierStories, required this.nextTierStoriesLeft, required this.nextTierValue,
    required this.levelProgress, required this.totalEarned, required this.tiers, required this.brands,
    required this.offers, required this.vouchers,
  });

  int get unseenVouchers => vouchers.where((v) => v.isDelivered && !v.seen).length;

  factory BayitoStarData.fromJson(Map<String, dynamic> j) {
    final rules = (j['rules'] as Map?)?.cast<String, dynamic>() ?? {};
    final stories = (j['stories'] as Map?)?.cast<String, dynamic>() ?? {};
    final cur = (j['currentTier'] as Map?)?.cast<String, dynamic>();
    final next = (j['nextTier'] as Map?)?.cast<String, dynamic>();
    List<T> list<T>(dynamic v, T Function(Map<String, dynamic>) f) =>
        v is List ? v.whereType<Map>().map((e) => f(e.cast<String, dynamic>())).toList() : <T>[];
    return BayitoStarData(
      enabled: j['enabled'] != false,
      requireBooking: rules['requireBooking'] == true,
      minReviewLength: _i(rules['minReviewLength']),
      title: _s(j['title']).isEmpty ? 'Bayito Star' : _s(j['title']),
      subtitle: _s(j['subtitle']),
      counted: _i(stories['counted']), totalStories: _i(stories['total']), pendingStories: _i(stories['pending']),
      readyToClaim: _i(j['readyToClaim']),
      currentTierName: cur == null ? null : _s(cur['name']),
      currentTierColor: cur == null ? null : colorFromHex(_s(cur['color'])),
      nextTierName: next == null ? null : _s(next['name']),
      nextTierColor: next == null ? null : colorFromHex(_s(next['color'])),
      nextTierStories: next == null ? 0 : _i(next['stories']),
      nextTierStoriesLeft: next == null ? 0 : _i(next['storiesLeft']),
      nextTierValue: next == null ? 0 : _d(next['totalValue']),
      levelProgress: _d(j['levelProgress']).clamp(0, 1).toDouble(),
      totalEarned: _d(j['totalEarned']),
      tiers: list(j['tiers'], StarTier.fromJson),
      brands: list(j['brands'], StarBrand.fromJson),
      offers: list(j['offers'], StarVoucher.fromJson),
      vouchers: list(j['vouchers'], StarVoucher.fromJson),
    );
  }
}

class StarStory {
  final String id, review, ratedFor, reason, reasonText, tableNumber, outletName, outletLogo;
  final int rating;
  final bool counted;
  final DateTime? createdAt;

  StarStory({
    required this.id, required this.review, required this.ratedFor, required this.reason, required this.reasonText,
    required this.tableNumber, required this.outletName, required this.outletLogo, required this.rating,
    required this.counted, this.createdAt,
  });

  factory StarStory.fromJson(Map<String, dynamic> j) => StarStory(
        id: _s(j['id']), review: _s(j['review']), ratedFor: _s(j['ratedFor']), reason: _s(j['reason']),
        reasonText: _s(j['reasonText']), tableNumber: _s(j['tableNumber']), outletName: _s(j['outletName']),
        outletLogo: _s(j['outletLogo']), rating: _i(j['rating']), counted: j['counted'] == true,
        createdAt: _dt(j['createdAt']),
      );
}
