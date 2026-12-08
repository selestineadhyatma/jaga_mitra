import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_theme.dart';
import 'app_icon.dart';

// ======================================================================
// Toast (padanan .toast di mockup)
// ======================================================================
final GlobalKey<ScaffoldMessengerState> messengerKey =
    GlobalKey<ScaffoldMessengerState>();

void showToast(String message) {
  final m = messengerKey.currentState;
  if (m == null) return;
  m.hideCurrentSnackBar();
  m.showSnackBar(
    SnackBar(
      content: Text(
        message,
        textAlign: TextAlign.center,
        style: TS.s(12.5, FontWeight.w600, C.white),
      ),
      backgroundColor: C.navy,
      behavior: SnackBarBehavior.floating,
      elevation: 6,
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 28),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(R.md)),
      duration: const Duration(seconds: 3),
    ),
  );
}

void pushPage(BuildContext context, Widget page) {
  Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
}

// ======================================================================
// Card
// ======================================================================
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.borderColor,
    this.margin = const EdgeInsets.only(bottom: 16),
  });

  final Widget child;
  final Color? borderColor;
  final EdgeInsetsGeometry margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: margin,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: C.surface,
        borderRadius: BorderRadius.circular(R.lg),
        border: Border.all(color: borderColor ?? C.lineSoft),
        boxShadow: Sh.card,
      ),
      child: child,
    );
  }
}

class CardTitle extends StatelessWidget {
  const CardTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(text, style: TS.s(14, FontWeight.w700, C.ink)),
    );
  }
}

// ======================================================================
// Button
// ======================================================================
enum BtnKind { primary, dark, ok, outline, outlineDanger }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onTap,
    this.kind = BtnKind.primary,
    this.small = false,
    this.block = false,
  });

  final String label;
  final VoidCallback? onTap;
  final BtnKind kind;
  final bool small;
  final bool block;

  @override
  Widget build(BuildContext context) {
    late final Color bg;
    late final Color fg;
    late final Color bd;
    switch (kind) {
      case BtnKind.primary:
        bg = C.accent;
        fg = C.white;
        bd = Colors.transparent;
        break;
      case BtnKind.dark:
        bg = C.ink;
        fg = C.white;
        bd = Colors.transparent;
        break;
      case BtnKind.ok:
        bg = C.ok;
        fg = C.white;
        bd = Colors.transparent;
        break;
      case BtnKind.outline:
        bg = C.surface;
        fg = C.ink;
        bd = C.borderStrong;
        break;
      case BtnKind.outlineDanger:
        bg = C.surface;
        fg = C.danger;
        bd = C.dangerBorder;
        break;
    }

    final radius = BorderRadius.circular(small ? R.sm : R.md);
    final button = Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(color: bd),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Padding(
          padding: small
              ? const EdgeInsets.symmetric(horizontal: 12, vertical: 8)
              : const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Row(
            mainAxisSize: block ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TS.s(small ? 12 : 13.5, FontWeight.w700, fg),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return block ? SizedBox(width: double.infinity, child: button) : button;
  }
}

// ======================================================================
// Badge
// ======================================================================
enum BadgeKind { ok, warn, danger, info, muted, accent }

class AppBadge extends StatelessWidget {
  const AppBadge(this.label, {super.key, this.kind = BadgeKind.muted, this.onTap});

  final String label;
  final BadgeKind kind;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    late final Color bg;
    late final Color fg;
    switch (kind) {
      case BadgeKind.ok:
        bg = C.okSoft;
        fg = C.okInk;
        break;
      case BadgeKind.warn:
        bg = C.warnSoft;
        fg = C.warnInk;
        break;
      case BadgeKind.danger:
        bg = C.dangerSoft;
        fg = C.dangerInk;
        break;
      case BadgeKind.info:
        bg = C.infoSoft;
        fg = C.infoInk;
        break;
      case BadgeKind.muted:
        bg = C.surfaceSubtle;
        fg = C.inkSecondary;
        break;
      case BadgeKind.accent:
        bg = C.accentSoft;
        fg = C.accentInk;
        break;
    }
    final chip = Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(R.pill),
      ),
      child: Text(label, style: TS.s(11, FontWeight.w700, fg)),
    );
    if (onTap == null) return chip;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: chip,
    );
  }
}

/// Tombol pil kecil bergaris (padanan `.city-btn`, mis. "2 Lokasi").
class PillButton extends StatelessWidget {
  const PillButton({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: C.surface,
      shape: const StadiumBorder(side: BorderSide(color: C.border)),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Text(label, style: TS.s(12, FontWeight.w600, C.ink)),
        ),
      ),
    );
  }
}

// ======================================================================
// Headers
// ======================================================================
class AppHeader extends StatelessWidget {
  const AppHeader({super.key, required this.left, this.right});

  final Widget left;
  final Widget? right;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      padding: EdgeInsets.fromLTRB(20, top + 12, 20, 16),
      decoration: const BoxDecoration(
        color: C.surface,
        border: Border(bottom: BorderSide(color: C.border)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: left),
          if (right != null) ...[const SizedBox(width: 12), right!],
        ],
      ),
    );
  }
}

class SubHeader extends StatelessWidget {
  const SubHeader({super.key, required this.title, this.subtitle, this.trailing});

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.of(context).padding.top;
    return Container(
      padding: EdgeInsets.fromLTRB(16, top + 8, 16, 12),
      decoration: const BoxDecoration(
        color: C.surface,
        border: Border(bottom: BorderSide(color: C.border)),
      ),
      child: Row(
        children: [
          Material(
            color: C.surface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(R.sm),
              side: const BorderSide(color: C.border),
            ),
            child: InkWell(
              onTap: () => Navigator.of(context).maybePop(),
              borderRadius: BorderRadius.circular(R.sm),
              child: const SizedBox(
                width: 38,
                height: 38,
                child: Center(child: AppIcon('back', size: 20)),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TS.s(14.5, FontWeight.w700, C.ink)),
                if (subtitle != null)
                  Text(subtitle!, style: TS.s(11, FontWeight.w400, C.inkMuted)),
              ],
            ),
          ),
          if (trailing != null) ...[const SizedBox(width: 12), trailing!],
        ],
      ),
    );
  }
}

/// Halaman turunan (tanpa navigasi bawah): header + daftar scroll.
class SubPage extends StatelessWidget {
  const SubPage({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    required this.children,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: C.bgCanvas,
      body: Column(
        children: [
          SubHeader(title: title, subtitle: subtitle, trailing: trailing),
          Expanded(
            child: ListView(
              padding: pagePadding(context, withNav: false),
              children: children,
            ),
          ),
        ],
      ),
    );
  }
}

EdgeInsets pagePadding(BuildContext context, {required bool withNav}) {
  final bottom = MediaQuery.of(context).padding.bottom;
  return EdgeInsets.fromLTRB(20, 16, 20, (withNav ? 112 : 24) + bottom);
}

/// Teks tautan kecil (padanan `.sec-link`).
class SecLink extends StatelessWidget {
  const SecLink(this.label, {super.key, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: Text(label, style: TS.s(12, FontWeight.w700, C.accent)),
      ),
    );
  }
}

// ======================================================================
// Floating pill navigation
// ======================================================================
class NavSpec {
  const NavSpec(this.icon, this.label);

  final String icon;
  final String label;
}

class NavPill extends StatelessWidget {
  const NavPill({
    super.key,
    required this.items,
    required this.index,
    required this.onTap,
  });

  final List<NavSpec> items;
  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).padding.bottom;
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding: EdgeInsets.only(bottom: 24 + bottom),
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: C.surface,
            borderRadius: BorderRadius.circular(R.xl),
            boxShadow: Sh.nav,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < items.length; i++) ...[
                if (i > 0) const SizedBox(width: 4),
                _NavItem(
                  spec: items[i],
                  active: i == index,
                  onTap: () => onTap(i),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.spec, required this.active, required this.onTap});

  final NavSpec spec;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: active,
      label: spec.label,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          height: 44,
          constraints: const BoxConstraints(minWidth: 44),
          padding: EdgeInsets.only(left: 12, right: active ? 16 : 12),
          decoration: BoxDecoration(
            color: active ? C.navy : Colors.transparent,
            borderRadius: BorderRadius.circular(R.pill),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AppIcon(spec.icon, size: 20, color: active ? C.white : C.inkMuted),
              if (active) ...[
                const SizedBox(width: 8),
                Text(spec.label, style: TS.s(12.5, FontWeight.w600, C.white)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// ======================================================================
// QR box (placeholder visual, algoritma sama dengan qrBox() di mockup)
// ======================================================================
class QrBox extends StatelessWidget {
  const QrBox({super.key, this.seed = 'jaga'});

  final String seed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 156,
        height: 156,
        margin: const EdgeInsets.fromLTRB(0, 16, 0, 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: C.surface,
          borderRadius: BorderRadius.circular(R.md),
          border: Border.all(color: C.border),
          boxShadow: Sh.subtle,
        ),
        child: CustomPaint(painter: _QrPainter(seed)),
      ),
    );
  }
}

class _QrPainter extends CustomPainter {
  _QrPainter(this.seed);

  final String seed;

  @override
  void paint(Canvas canvas, Size size) {
    const n = 25;
    final cell = size.width / n;

    var s = 0;
    for (final ch in seed.codeUnits) {
      s = (s * 31 + ch) % 233280;
    }
    double rnd() {
      s = (s * 9301 + 49297) % 233280;
      return s / 233280;
    }

    bool inFinder(int x, int y) =>
        (x < 8 && y < 8) || (x >= n - 8 && y < 8) || (x < 8 && y >= n - 8);

    final fill = Paint()..color = C.ink;
    for (var y = 0; y < n; y++) {
      for (var x = 0; x < n; x++) {
        if (!inFinder(x, y) && rnd() > 0.5) {
          canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, cell, cell), fill);
        }
      }
    }

    final stroke = Paint()
      ..color = C.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = cell;
    void finder(int x, int y) {
      canvas.drawRect(
        Rect.fromLTWH((x + 0.5) * cell, (y + 0.5) * cell, 6 * cell, 6 * cell),
        stroke,
      );
      canvas.drawRect(
        Rect.fromLTWH((x + 2) * cell, (y + 2) * cell, 3 * cell, 3 * cell),
        fill,
      );
    }

    finder(0, 0);
    finder(n - 7, 0);
    finder(0, n - 7);
  }

  @override
  bool shouldRepaint(covariant _QrPainter old) => old.seed != seed;
}
