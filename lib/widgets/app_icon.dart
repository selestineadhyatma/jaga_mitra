import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_colors.dart';

class _Ic {
  const _Ic(this.inner, [this.strokeWidth = 1.8]);

  final String inner;
  final double strokeWidth;
}

/// Ikon SVG — path disalin persis dari objek `ICONS` di mockup-webview/js/app.js.
class AppIcon extends StatelessWidget {
  const AppIcon(this.name, {super.key, this.size = 20, this.color = C.ink});

  final String name;
  final double size;
  final Color color;

  static const Map<String, _Ic> _icons = {
    'store': _Ic(
      '<path d="M3 9 5 4h14l2 5"/>'
      '<path d="M3 9a3 3 0 0 0 6 0 3 3 0 0 0 6 0 3 3 0 0 0 6 0"/>'
      '<path d="M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2v-7"/>',
    ),
    'calendar': _Ic(
      '<rect x="3" y="4" width="20" height="20" rx="3"/>'
      '<path d="M16 2v4M8 2v4M3 10h18"/>',
    ),
    'refund': _Ic(
      '<path d="M3 12a9 9 0 1 0 3-6.7L3 8"/><path d="M3 3v5h5"/>',
    ),
    'wallet': _Ic(
      '<rect x="3" y="5" width="18" height="14" rx="3"/><path d="M16 12h5"/>',
    ),
    'layers': _Ic(
      '<path d="m12 3 9 4.5-9 4.5-9-4.5L12 3Z"/>'
      '<path d="m3 12 9 4.5 9-4.5"/>'
      '<path d="m3 16.5 9 4.5 9-4.5"/>',
    ),
    'qr': _Ic(
      '<rect x="3" y="3" width="7" height="7" rx="1"/>'
      '<rect x="14" y="3" width="7" height="7" rx="1"/>'
      '<rect x="3" y="14" width="7" height="7" rx="1"/>'
      '<path d="M14 14h3v3h-3zM19 14v5h-5"/>',
    ),
    'ban': _Ic(
      '<circle cx="12" cy="12" r="9"/><path d="m5.6 5.6 12.8 12.8"/>',
    ),
    'alert': _Ic(
      '<circle cx="12" cy="12" r="9"/><path d="M12 8v5M12 16.5h.01"/>',
    ),
    'back': _Ic('<path d="m15 18-6-6 6-6"/>', 2),
  };

  static String _hex(Color c) {
    // ignore: deprecated_member_use
    final rgb = c.value & 0xFFFFFF;
    return '#${rgb.toRadixString(16).padLeft(6, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final ic = _icons[name];
    if (ic == null) return SizedBox(width: size, height: size);
    final svg = '<svg xmlns="http://www.w3.org/2000/svg" '
        'viewBox="0 0 24 24" fill="none" stroke="${_hex(color)}" '
        'stroke-width="${ic.strokeWidth}" stroke-linecap="round" '
        'stroke-linejoin="round">${ic.inner}</svg>';
    return SvgPicture.string(svg, width: size, height: size);
  }
}
