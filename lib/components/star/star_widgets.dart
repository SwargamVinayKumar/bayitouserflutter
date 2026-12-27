import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../../models/responseModels/star_response_model.dart';
import '../../utils/custom_color.dart';

const Color starGold = Color(0xFFE9B949);
const Color starDeep = Color(0xFF011C14);
final _rupee = NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
String rupee(num v) => _rupee.format(v);

// ════════════════════════════ shapes ════════════════════════════

Path starPath(Size size, {int points = 5, double inner = 0.45}) {
  final path = Path();
  final c = Offset(size.width / 2, size.height / 2);
  final r = math.min(size.width, size.height) / 2;
  for (int i = 0; i < points * 2; i++) {
    final rad = (i.isEven ? r : r * inner);
    final a = -math.pi / 2 + i * math.pi / points;
    final p = Offset(c.dx + rad * math.cos(a), c.dy + rad * math.sin(a));
    i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
  }
  return path..close();
}

class StarShape extends StatelessWidget {
  final double size;
  final Gradient gradient;
  final Color? border;
  const StarShape({super.key, required this.size, required this.gradient, this.border});

  @override
  Widget build(BuildContext context) => CustomPaint(size: Size.square(size), painter: _StarPainter(gradient, border));
}

class _StarPainter extends CustomPainter {
  final Gradient gradient;
  final Color? border;
  _StarPainter(this.gradient, this.border);

  @override
  void paint(Canvas canvas, Size size) {
    final p = starPath(size);
    canvas.drawShadow(p, Colors.black, 6, false);
    canvas.drawPath(p, Paint()..shader = gradient.createShader(Offset.zero & size));
    if (border != null) {
      canvas.drawPath(p, Paint()..style = PaintingStyle.stroke..strokeWidth = 2..color = border!);
    }
  }

  @override
  bool shouldRepaint(covariant _StarPainter old) => old.gradient != gradient;
}

// twinkling background stars for the hero card
class SparklePainter extends CustomPainter {
  final double t;
  final List<Offset> seeds;
  SparklePainter(this.t, this.seeds);

  @override
  void paint(Canvas canvas, Size size) {
    for (int i = 0; i < seeds.length; i++) {
      final phase = (t + i / seeds.length) % 1.0;
      final o = (math.sin(phase * math.pi * 2) + 1) / 2;
      final s = 2.0 + 5 * o;
      final pos = Offset(seeds[i].dx * size.width, seeds[i].dy * size.height);
      canvas.save();
      canvas.translate(pos.dx - s / 2, pos.dy - s / 2);
      canvas.drawPath(starPath(Size.square(s), points: 4, inner: 0.3), Paint()..color = Colors.white.withOpacity(0.15 + 0.6 * o));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant SparklePainter old) => old.t != t;
}

class _RingPainter extends CustomPainter {
  final double value;
  final Color color;
  _RingPainter(this.value, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final stroke = size.width * 0.07;
    final r = rect.deflate(stroke / 2);
    canvas.drawArc(r, 0, math.pi * 2, false, Paint()..style = PaintingStyle.stroke..strokeWidth = stroke..color = Colors.white.withOpacity(0.12));
    if (value <= 0) return;
    canvas.drawArc(
      r, -math.pi / 2, math.pi * 2 * value, false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..shader = SweepGradient(
          startAngle: -math.pi / 2, endAngle: math.pi * 1.5,
          colors: [color.withOpacity(0.6), color, starGold],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) => old.value != value || old.color != color;
}

// ════════════════════════════ hero ════════════════════════════

class StarHero extends StatefulWidget {
  final BayitoStarData data;
  final VoidCallback onStoriesTap;
  const StarHero({super.key, required this.data, required this.onStoriesTap});

  @override
  State<StarHero> createState() => _StarHeroState();
}

class _StarHeroState extends State<StarHero> with TickerProviderStateMixin {
  late final AnimationController _spin = AnimationController(vsync: this, duration: const Duration(seconds: 14))..repeat();
  late final AnimationController _twinkle = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
  final _seeds = List.generate(16, (i) {
    final r = math.Random(i * 7 + 3);
    return Offset(r.nextDouble(), r.nextDouble());
  });

  @override
  void dispose() {
    _spin.dispose();
    _twinkle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.data;
    final accent = d.nextTierColor ?? d.currentTierColor ?? CustomColors.orange;
    final allDone = d.nextTierName == null && d.tiers.isNotEmpty;

    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF0B5A40), CustomColors.secondary, starDeep]),
        ),
        child: Stack(children: [
          // slow rotating glow behind the star
          Positioned(
            left: -70, top: -70,
            child: RotationTransition(
              turns: _spin,
              child: ImageFiltered(
                imageFilter: ui.ImageFilter.blur(sigmaX: 30, sigmaY: 30),
                child: Container(
                  width: 260, height: 260,
                  decoration: BoxDecoration(shape: BoxShape.circle, gradient: SweepGradient(colors: [accent.withOpacity(0.0), accent.withOpacity(0.55), starGold.withOpacity(0.4), accent.withOpacity(0.0)])),
                ),
              ),
            ),
          ),
          Positioned.fill(child: AnimatedBuilder(animation: _twinkle, builder: (_, __) => CustomPaint(painter: SparklePainter(_twinkle.value, _seeds)))),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                // progress ring + star + animated count
                SizedBox(
                  width: 128, height: 128,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: d.levelProgress),
                    duration: const Duration(milliseconds: 1400),
                    curve: Curves.easeOutCubic,
                    builder: (_, v, __) => CustomPaint(
                      painter: _RingPainter(v, accent),
                      child: Center(
                        child: Stack(alignment: Alignment.center, children: [
                          const StarShape(size: 82, gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFFFFD77A), CustomColors.orange])),
                          TweenAnimationBuilder<int>(
                            tween: IntTween(begin: 0, end: d.counted),
                            duration: const Duration(milliseconds: 1200),
                            builder: (_, n, __) => Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Text('$n', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: starDeep)),
                            ),
                          ),
                        ]),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(20)),
                      child: Text((d.currentTierName ?? 'Rising storyteller').toUpperCase(),
                          style: TextStyle(color: d.currentTierColor ?? starGold, fontWeight: FontWeight.w800, fontSize: 10, letterSpacing: 1.2)),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      allDone ? 'All levels unlocked!' : '${d.nextTierStoriesLeft} ${d.nextTierStoriesLeft == 1 ? 'story' : 'stories'} to go',
                      style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800, height: 1.15),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      allDone ? 'You are a legend. Watch out for special gifts.' : 'to unlock ${d.nextTierName} · ${rupee(d.nextTierValue)} in vouchers',
                      style: TextStyle(color: Colors.white.withOpacity(0.75), fontSize: 13, height: 1.3),
                    ),
                  ]),
                ),
              ]),
              const SizedBox(height: 18),
              Row(children: [
                _HeroStat(label: 'Stories', value: '${d.counted}', onTap: widget.onStoriesTap),
                _HeroStat(label: 'Ready to claim', value: '${d.readyToClaim}', highlight: d.readyToClaim > 0),
                _HeroStat(label: 'Earned', value: rupee(d.totalEarned)),
              ]),
              if (d.pendingStories > 0) ...[
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: widget.onStoriesTap,
                  child: Text('${d.pendingStories} more ${d.pendingStories == 1 ? 'story is' : 'stories are'} waiting to count · see why ›',
                      style: TextStyle(color: starGold.withOpacity(0.95), fontSize: 12, fontWeight: FontWeight.w600)),
                ),
              ],
            ]),
          ),
        ]),
      ),
    );
  }
}

class _HeroStat extends StatelessWidget {
  final String label, value;
  final bool highlight;
  final VoidCallback? onTap;
  const _HeroStat({required this.label, required this.value, this.highlight = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
          decoration: BoxDecoration(
            color: highlight ? CustomColors.orange : Colors.white.withOpacity(0.08),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, style: TextStyle(color: highlight ? starDeep : Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(color: highlight ? starDeep.withOpacity(0.8) : Colors.white.withOpacity(0.65), fontSize: 11)),
          ]),
        ),
      ),
    );
  }
}

// ════════════════════════════ journey ════════════════════════════

class TierJourney extends StatelessWidget {
  final List<StarTier> tiers;
  final int counted;
  final String busyKey;
  final void Function(StarTier) onTap;
  const TierJourney({super.key, required this.tiers, required this.counted, required this.busyKey, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      for (int i = 0; i < tiers.length; i++)
        _TierNode(
          tier: tiers[i],
          isFirst: i == 0,
          isLast: i == tiers.length - 1,
          // line below this node is "filled" when the next tier is unlocked
          lineFilled: i < tiers.length - 1 && tiers[i + 1].state != TierState.locked,
          busy: busyKey == tiers[i].key,
          onTap: () => onTap(tiers[i]),
        ),
    ]);
  }
}

class _TierNode extends StatefulWidget {
  final StarTier tier;
  final bool isFirst, isLast, lineFilled, busy;
  final VoidCallback onTap;
  const _TierNode({required this.tier, required this.isFirst, required this.isLast, required this.lineFilled, required this.busy, required this.onTap});

  @override
  State<_TierNode> createState() => _TierNodeState();
}

class _TierNodeState extends State<_TierNode> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300));

  @override
  void initState() {
    super.initState();
    if (widget.tier.state == TierState.unlocked) _pulse.repeat(reverse: true);
  }

  @override
  void didUpdateWidget(covariant _TierNode old) {
    super.didUpdateWidget(old);
    if (widget.tier.state == TierState.unlocked && !_pulse.isAnimating) _pulse.repeat(reverse: true);
    if (widget.tier.state != TierState.unlocked && _pulse.isAnimating) _pulse.stop();
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tier;
    final locked = t.state == TierState.locked;
    final c = locked ? CustomColors.darkGray : t.color;

    return IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        // timeline
        SizedBox(
          width: 54,
          child: Column(children: [
            Expanded(child: Container(width: 3, color: widget.isFirst ? Colors.transparent : (locked ? CustomColors.gray : t.color.withOpacity(0.5)))),
            AnimatedBuilder(
              animation: _pulse,
              builder: (_, child) => Container(
                width: 46, height: 46,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: t.state == TierState.unlocked
                      ? [BoxShadow(color: t.color.withOpacity(0.25 + 0.35 * _pulse.value), blurRadius: 8 + 14 * _pulse.value, spreadRadius: 1 + 3 * _pulse.value)]
                      : null,
                ),
                child: child,
              ),
              child: Stack(alignment: Alignment.center, children: [
                StarShape(
                  size: 46,
                  gradient: locked
                      ? const LinearGradient(colors: [Color(0xFFE6E6E6), Color(0xFFCFCFCF)])
                      : LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color.lerp(t.color, Colors.white, 0.35)!, t.color]),
                ),
                Icon(
                  locked ? Icons.lock_rounded : t.state == TierState.fulfilled ? Icons.check_rounded : t.state == TierState.claimed ? Icons.local_shipping_rounded : Icons.card_giftcard_rounded,
                  size: 15, color: locked ? CustomColors.midGray : Colors.white,
                ),
              ]),
            ),
            Expanded(child: Container(width: 3, color: widget.isLast ? Colors.transparent : (widget.lineFilled ? t.color.withOpacity(0.5) : CustomColors.white.withOpacity(0.5)))),
          ]),
        ),
        const SizedBox(width: 8),
        // card
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              elevation: locked ? 0 : 2,
              shadowColor: c.withOpacity(0.25),
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: widget.onTap,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: locked ? CustomColors.gray : c.withOpacity(0.45), width: locked ? 1 : 1.4),
                    gradient: locked ? null : LinearGradient(colors: [c.withOpacity(0.10), Colors.white], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Expanded(
                        child: Text(t.name, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: locked ? CustomColors.midBlack : CustomColors.secondary)),
                      ),
                      Text(rupee(t.totalValue), style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: locked ? CustomColors.midGray : c)),
                    ]),
                    const SizedBox(height: 2),
                    Text(
                      '${t.stories} stories · ${t.voucherCount} × ${rupee(t.voucherValue)} voucher${t.voucherCount > 1 ? 's' : ''}${t.tagline.isNotEmpty ? ' · ${t.tagline}' : ''}',
                      style: const TextStyle(fontSize: 12, color: CustomColors.midGray),
                    ),
                    const SizedBox(height: 10),
                    _tierFooter(t, c),
                  ]),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _tierFooter(StarTier t, Color c) {
    switch (t.state) {
      case TierState.locked:
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: t.progress),
              duration: const Duration(milliseconds: 900),
              builder: (_, v, __) => LinearProgressIndicator(value: v, minHeight: 6, backgroundColor: CustomColors.gray, color: t.color.withOpacity(0.7)),
            ),
          ),
          const SizedBox(height: 6),
          Text('${t.storiesLeft} more ${t.storiesLeft == 1 ? 'story' : 'stories'} to unlock', style: const TextStyle(fontSize: 12, color: CustomColors.midBlack, fontWeight: FontWeight.w600)),
        ]);
      case TierState.unlocked:
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(gradient: LinearGradient(colors: [c, Color.lerp(c, starGold, 0.5)!]), borderRadius: BorderRadius.circular(12)),
          child: Center(
            child: widget.busy
                ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : Text('🎁  Claim ${rupee(t.totalValue)}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
          ),
        );
      case TierState.claimed:
        return _pill(Icons.hourglass_top_rounded, 'Claimed · your voucher is on its way', CustomColors.orange);
      case TierState.fulfilled:
        return _pill(Icons.verified_rounded, 'Delivered · see My vouchers', CustomColors.secondary);
    }
  }

  Widget _pill(IconData icon, String text, Color color) => Row(children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 6),
        Flexible(child: Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color))),
      ]);
}

// ════════════════════════════ offers ════════════════════════════

class OfferCard extends StatelessWidget {
  final StarVoucher offer;
  final bool busy;
  final VoidCallback onClaim;
  const OfferCard({super.key, required this.offer, required this.busy, required this.onClaim});

  @override
  Widget build(BuildContext context) {
    final left = offer.offerExpiresAt?.difference(DateTime.now());
    final expiry = left == null ? '' : left.inDays >= 1 ? '${left.inDays} day${left.inDays == 1 ? '' : 's'} left' : '${math.max(1, left.inHours)}h left';
    return Container(
      width: 250,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFFFB86B), CustomColors.orange, Color(0xFFE4711A)]),
        boxShadow: [BoxShadow(color: CustomColors.orange.withOpacity(0.35), blurRadius: 14, offset: const Offset(0, 6))],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          const Icon(Icons.auto_awesome, color: Colors.white, size: 18),
          const SizedBox(width: 6),
          const Text('JUST FOR YOU', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 11, letterSpacing: 1.2)),
          const Spacer(),
          if (expiry.isNotEmpty)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.25), borderRadius: BorderRadius.circular(10)),
              child: Text(expiry, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700)),
            ),
        ]),
        const SizedBox(height: 10),
        Text(rupee(offer.amount), style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900)),
        Text(offer.title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 14)),
        if (offer.message.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(offer.message, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12)),
          ),
        const Spacer(),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: busy ? null : onClaim,
            style: ElevatedButton.styleFrom(backgroundColor: starDeep, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(vertical: 12)),
            child: busy
                ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Text('Claim gift', style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ),
      ]),
    );
  }
}

// ════════════════════════════ voucher ticket ════════════════════════════

class _TicketClipper extends CustomClipper<Path> {
  final double notchAt; // 0..1 horizontal position of the perforation
  _TicketClipper(this.notchAt);

  @override
  Path getClip(Size size) {
    const r = 10.0;
    final x = size.width * notchAt;
    final rect = RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(18));
    final base = Path()..addRRect(rect);
    final notches = Path()
      ..addOval(Rect.fromCircle(center: Offset(x, 0), radius: r))
      ..addOval(Rect.fromCircle(center: Offset(x, size.height), radius: r));
    return Path.combine(PathOperation.difference, base, notches);
  }

  @override
  bool shouldReclip(covariant _TicketClipper old) => old.notchAt != notchAt;
}

class VoucherTicket extends StatefulWidget {
  final StarVoucher voucher;
  final StarBrand? brand;
  final VoidCallback onReveal;
  final void Function(String url) onOpenLink;
  const VoucherTicket({super.key, required this.voucher, required this.brand, required this.onReveal, required this.onOpenLink});

  @override
  State<VoucherTicket> createState() => _VoucherTicketState();
}

class _VoucherTicketState extends State<VoucherTicket> {
  bool _revealed = false;

  void _copy(String label, String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$label copied'), duration: const Duration(seconds: 1), backgroundColor: CustomColors.secondary));
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.voucher;
    final delivered = v.isDelivered;
    final statusText = {
      'requested': 'On its way',
      'fulfilled': 'Delivered',
      'rejected': 'Not approved',
      'cancelled': 'Cancelled',
      'expired': 'Expired',
    }[v.status] ?? v.status;
    final statusColor = delivered ? const Color(0xFF1E7A57) : v.status == 'requested' ? CustomColors.orange : CustomColors.midGray;
    final faded = ['rejected', 'cancelled', 'expired'].contains(v.status);

    return Opacity(
      opacity: faded ? 0.6 : 1,
      child: ClipPath(
        clipper: _TicketClipper(0.30),
        child: Container(
          decoration: BoxDecoration(
            gradient: delivered
                ? const LinearGradient(colors: [Color(0xFF0B5A40), CustomColors.secondary], begin: Alignment.topLeft, end: Alignment.bottomRight)
                : null,
            color: delivered ? null : const Color(0xFFF7F8F7),
          ),
          child: IntrinsicHeight(
            child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              // stub
              Container(
                width: 96,
                padding: const EdgeInsets.all(12),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  BrandLogo(brand: widget.brand, name: v.brandName, size: 40, dark: delivered),
                  const SizedBox(height: 8),
                  FittedBox(child: Text(rupee(v.amount), style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: delivered ? starGold : CustomColors.secondary))),
                ]),
              ),
              // dashed perforation
              SizedBox(width: 1, child: CustomPaint(painter: _DashPainter(delivered ? Colors.white24 : CustomColors.darkGray))),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Expanded(
                        child: Text(v.brandName.isEmpty ? 'Gift voucher' : v.brandName, maxLines: 1, overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14, color: delivered ? Colors.white : CustomColors.secondary)),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(color: delivered ? Colors.white.withOpacity(0.15) : statusColor.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                        child: Text(statusText, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w800, color: delivered ? starGold : statusColor)),
                      ),
                    ]),
                    const SizedBox(height: 2),
                    Text(v.source == 'tier' ? '${v.tierName} reward' : v.title, maxLines: 1, overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: delivered ? Colors.white70 : CustomColors.midGray)),
                    const SizedBox(height: 10),
                    if (delivered && v.hasSecret) _secret(v) else _note(v),
                  ]),
                ),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _note(StarVoucher v) {
    String t;
    if (v.status == 'requested') {
      t = 'We are getting your gift card ready. You will get a notification.';
    } else if (v.rejectReason.isNotEmpty) {
      t = v.rejectReason;
    } else {
      t = v.voucherNumber;
    }
    return Text(t, style: const TextStyle(fontSize: 12, color: CustomColors.midBlack, height: 1.3));
  }

  Widget _secret(StarVoucher v) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 450),
      transitionBuilder: (child, anim) => AnimatedBuilder(
        animation: anim,
        child: child,
        builder: (_, c) => Transform(alignment: Alignment.center, transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateX((1 - anim.value) * math.pi / 2), child: c),
      ),
      child: !_revealed
          ? GestureDetector(
              key: const ValueKey('hidden'),
              onTap: () {
                setState(() => _revealed = true);
                HapticFeedback.mediumImpact();
                if (!v.seen) widget.onReveal();
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  gradient: const LinearGradient(colors: [starGold, CustomColors.orange]),
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Icon(Icons.touch_app_rounded, size: 16, color: starDeep),
                  const SizedBox(width: 6),
                  Text(v.seen ? 'Tap to show code' : 'Tap to reveal your code', style: const TextStyle(fontWeight: FontWeight.w800, color: starDeep, fontSize: 13)),
                ]),
              ),
            )
          : Column(key: const ValueKey('shown'), crossAxisAlignment: CrossAxisAlignment.start, children: [
              if (v.code.isNotEmpty) _codeRow('Code', v.code),
              if (v.pin.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 6), child: _codeRow('PIN', v.pin)),
              if (v.redeemLink.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: GestureDetector(
                    onTap: () => widget.onOpenLink(v.redeemLink),
                    child: const Row(children: [
                      Icon(Icons.open_in_new_rounded, size: 14, color: starGold),
                      SizedBox(width: 4),
                      Text('Redeem now', style: TextStyle(color: starGold, fontWeight: FontWeight.w800, fontSize: 12)),
                    ]),
                  ),
                ),
              if (v.codeExpiresAt != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text('Valid till ${DateFormat('d MMM yyyy').format(v.codeExpiresAt!)}', style: const TextStyle(color: Colors.white60, fontSize: 11)),
                ),
            ]),
    );
  }

  Widget _codeRow(String label, String value) => GestureDetector(
        onTap: () => _copy(label, value),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.white24)),
          child: Row(children: [
            Text('$label  ', style: const TextStyle(color: Colors.white60, fontSize: 11)),
            Expanded(child: SelectableText(value, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 1.2, fontFamily: 'monospace', fontSize: 13))),
            const Icon(Icons.copy_rounded, size: 15, color: starGold),
          ]),
        ),
      );
}

class _DashPainter extends CustomPainter {
  final Color color;
  _DashPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = color..strokeWidth = 1;
    double y = 14;
    while (y < size.height - 14) {
      canvas.drawLine(Offset(0, y), Offset(0, y + 5), p);
      y += 9;
    }
  }

  @override
  bool shouldRepaint(covariant _DashPainter old) => false;
}

class BrandLogo extends StatelessWidget {
  final StarBrand? brand;
  final String name;
  final double size;
  final bool dark;
  const BrandLogo({super.key, this.brand, required this.name, this.size = 40, this.dark = false});

  @override
  Widget build(BuildContext context) {
    final logo = brand?.logo ?? '';
    final src = (name.isNotEmpty ? name : (brand?.name ?? '')).trim();
    final letter = src.isEmpty ? '?' : src.substring(0, 1).toUpperCase();
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(size * 0.28), border: Border.all(color: dark ? Colors.transparent : CustomColors.gray)),
      clipBehavior: Clip.antiAlias,
      padding: EdgeInsets.all(size * 0.12),
      child: logo.isNotEmpty
          ? CachedNetworkImage(imageUrl: logo, fit: BoxFit.contain, errorWidget: (_, __, ___) => _letter(letter))
          : _letter(letter),
    );
  }

  Widget _letter(String l) => Center(child: Text(l, style: TextStyle(fontWeight: FontWeight.w900, fontSize: size * 0.45, color: CustomColors.secondary)));
}

// ════════════════════════════ platform picker ════════════════════════════

/// Returns one brand key per voucher, or null if dismissed.
Future<List<String>?> showBrandPicker(
  BuildContext context, {
  required String title,
  required String subtitle,
  required List<StarBrand> brands,
  required int voucherCount,
  required double voucherValue,
}) {
  return showModalBottomSheet<List<String>>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _BrandPickerSheet(title: title, subtitle: subtitle, brands: brands, voucherCount: voucherCount, voucherValue: voucherValue),
  );
}

class _BrandPickerSheet extends StatefulWidget {
  final String title, subtitle;
  final List<StarBrand> brands;
  final int voucherCount;
  final double voucherValue;
  const _BrandPickerSheet({required this.title, required this.subtitle, required this.brands, required this.voucherCount, required this.voucherValue});

  @override
  State<_BrandPickerSheet> createState() => _BrandPickerSheetState();
}

class _BrandPickerSheetState extends State<_BrandPickerSheet> {
  late List<String?> _picked = List<String?>.filled(widget.voucherCount, widget.brands.length == 1 ? widget.brands.first.key : null);
  int _slot = 0;
  bool _sameForAll = true;

  void _pick(String key) {
    HapticFeedback.selectionClick();
    setState(() {
      if (_sameForAll) {
        _picked = List<String?>.filled(widget.voucherCount, key);
      } else {
        _picked[_slot] = key;
        if (_slot < widget.voucherCount - 1) _slot++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final done = _picked.every((e) => e != null);
    final current = _sameForAll ? _picked.first : _picked[_slot];
    return Container(
      decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + MediaQuery.of(context).padding.bottom),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: CustomColors.darkGray, borderRadius: BorderRadius.circular(4)))),
        const SizedBox(height: 16),
        Text(widget.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: CustomColors.secondary)),
        const SizedBox(height: 4),
        Text(widget.subtitle, style: const TextStyle(color: CustomColors.midGray, fontSize: 13)),
        if (widget.voucherCount > 1) ...[
          const SizedBox(height: 12),
          Row(children: [
            Switch(value: _sameForAll, activeColor: CustomColors.orange, onChanged: (v) => setState(() { _sameForAll = v; _slot = 0; })),
            const Text('Same platform for all vouchers', style: TextStyle(fontWeight: FontWeight.w600, color: CustomColors.secondary)),
          ]),
          if (!_sameForAll)
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: widget.voucherCount,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final b = widget.brands.where((x) => x.key == _picked[i]).toList();
                  final sel = i == _slot;
                  return ChoiceChip(
                    selected: sel,
                    selectedColor: CustomColors.secondary,
                    labelStyle: TextStyle(color: sel ? Colors.white : CustomColors.secondary, fontWeight: FontWeight.w700),
                    label: Text('${i + 1} · ${b.isEmpty ? 'pick' : b.first.name.split(' ').first}'),
                    onSelected: (_) => setState(() => _slot = i),
                  );
                },
              ),
            ),
        ],
        const SizedBox(height: 14),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.95,
          children: widget.brands.map((b) {
            final sel = current == b.key;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: sel ? CustomColors.orange.withOpacity(0.1) : const Color(0xFFF7F8F7),
                border: Border.all(color: sel ? CustomColors.orange : Colors.transparent, width: 2),
              ),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => _pick(b.key),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    BrandLogo(brand: b, name: b.name, size: 44),
                    const SizedBox(height: 8),
                    Text(b.name, maxLines: 2, textAlign: TextAlign.center, overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: CustomColors.secondary)),
                  ]),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: done ? () => Navigator.pop(context, _picked.map((e) => e!).toList()) : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: CustomColors.secondary, foregroundColor: Colors.white, disabledBackgroundColor: CustomColors.darkGray,
              padding: const EdgeInsets.symmetric(vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(
              done ? 'Claim ${widget.voucherCount > 1 ? '${widget.voucherCount} × ' : ''}${rupee(widget.voucherValue)}' : 'Pick a platform',
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Center(child: Text('Gift cards are sent by Bayito after a quick check.', style: TextStyle(fontSize: 11, color: CustomColors.midGray))),
      ]),
    );
  }
}

// ════════════════════════════ celebration ════════════════════════════

Future<void> showCelebration(BuildContext context, {required String title, required String message, required Color color}) {
  HapticFeedback.heavyImpact();
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'celebration',
    barrierColor: Colors.black.withOpacity(0.55),
    transitionDuration: const Duration(milliseconds: 350),
    pageBuilder: (ctx, _, __) => _Celebration(title: title, message: message, color: color),
    transitionBuilder: (_, anim, __, child) => ScaleTransition(scale: CurvedAnimation(parent: anim, curve: Curves.easeOutBack), child: child),
  );
}

class _Celebration extends StatefulWidget {
  final String title, message;
  final Color color;
  const _Celebration({required this.title, required this.message, required this.color});

  @override
  State<_Celebration> createState() => _CelebrationState();
}

class _CelebrationState extends State<_Celebration> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2600))..forward();
  final _parts = List.generate(70, (i) => _Confetti(math.Random(i)));

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Positioned.fill(child: IgnorePointer(child: AnimatedBuilder(animation: _c, builder: (_, __) => CustomPaint(painter: _ConfettiPainter(_c.value, _parts))))),
      Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 32),
            padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(28)),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              StarShape(size: 86, gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color.lerp(widget.color, Colors.white, 0.4)!, widget.color])),
              const SizedBox(height: 16),
              Text(widget.title, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: CustomColors.secondary)),
              const SizedBox(height: 8),
              Text(widget.message, textAlign: TextAlign.center, style: const TextStyle(fontSize: 14, color: CustomColors.midBlack, height: 1.4)),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(backgroundColor: CustomColors.orange, foregroundColor: starDeep, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))),
                  child: const Text('Awesome!', style: TextStyle(fontWeight: FontWeight.w900)),
                ),
              ),
            ]),
          ),
        ),
      ),
    ]);
  }
}

class _Confetti {
  final double x, speed, drift, spin, size;
  final Color color;
  _Confetti(math.Random r)
      : x = r.nextDouble(),
        speed = 0.6 + r.nextDouble() * 0.8,
        drift = (r.nextDouble() - 0.5) * 0.3,
        spin = r.nextDouble() * 10,
        size = 5 + r.nextDouble() * 6,
        color = [CustomColors.orange, starGold, const Color(0xFF4FB286), const Color(0xFF3D8BFD), Colors.white][r.nextInt(5)];
}

class _ConfettiPainter extends CustomPainter {
  final double t;
  final List<_Confetti> parts;
  _ConfettiPainter(this.t, this.parts);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in parts) {
      final y = -20 + (size.height + 40) * (t * p.speed);
      if (y > size.height + 20) continue;
      final x = size.width * (p.x + p.drift * t) + math.sin(t * 8 + p.spin) * 12;
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(t * p.spin);
      canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.5), const Radius.circular(1.5)),
          Paint()..color = p.color.withOpacity((1 - t).clamp(0, 1).toDouble()));
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter old) => old.t != t;
}
