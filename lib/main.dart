import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'screens/merchant_shell.dart';
import 'state/merchant_store.dart';
import 'theme/app_colors.dart';
import 'theme/app_theme.dart';
import 'widgets/ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(
    ChangeNotifierProvider(
      create: (_) => MerchantStore(),
      child: const JagaMitraApp(),
    ),
  );
}

/// Ukuran bingkai iPhone (px logis) dan posisi layarnya di dalam gambar
/// `assets/images/iphone_frame.png`.
const double _frameW = 508;
const double _frameH = 1052;
const double _scrL = 26;
const double _scrT = 28;
const double _scrW = 458;
const double _scrH = 995;

/// Di layar lebar (web / desktop / tablet) aplikasi ditampilkan di dalam
/// bingkai iPhone. Di HP asli, tampil layar penuh.
Widget _phoneFrame(BuildContext context, Widget? child) {
  final app = child ?? const SizedBox.shrink();
  final mq = MediaQuery.of(context);
  if (mq.size.width <= 600) return app;

  const insetTop = 62.0; // area Dynamic Island + status bar
  const insetBottom = 22.0; // home indicator

  return ColoredBox(
    color: C.bgBackdrop,
    child: Center(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: FittedBox(
          fit: BoxFit.contain,
          child: SizedBox(
            width: _frameW,
            height: _frameH,
            child: Stack(
              children: [
                // Aplikasi di dalam layar
                Positioned(
                  left: _scrL,
                  top: _scrT,
                  width: _scrW,
                  height: _scrH,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(56),
                    child: ColoredBox(
                      color: C.bgCanvas,
                      child: MediaQuery(
                        data: mq.copyWith(
                          size: const Size(_scrW, _scrH),
                          padding: const EdgeInsets.only(
                            top: insetTop,
                            bottom: insetBottom,
                          ),
                          viewPadding: const EdgeInsets.only(
                            top: insetTop,
                            bottom: insetBottom,
                          ),
                        ),
                        child: app,
                      ),
                    ),
                  ),
                ),
                // Status bar iOS (jam, sinyal, wifi, baterai)
                const Positioned(
                  left: _scrL + 38,
                  top: _scrT + 25,
                  child: IgnorePointer(child: _StatusTime()),
                ),
                const Positioned(
                  right: _frameW - _scrL - _scrW + 34,
                  top: _scrT + 25,
                  child: IgnorePointer(child: _StatusIcons()),
                ),
                // Bingkai iPhone di atas aplikasi (Dynamic Island ikut tampil)
                Positioned.fill(
                  child: IgnorePointer(
                    child: Image.asset(
                      'assets/images/iphone_frame.png',
                      fit: BoxFit.fill,
                      filterQuality: FilterQuality.high,
                    ),
                  ),
                ),
                // Home indicator
                Positioned(
                  left: _scrL + (_scrW - 140) / 2,
                  top: _scrT + _scrH - 13,
                  child: IgnorePointer(
                    child: Container(
                      width: 140,
                      height: 5,
                      decoration: BoxDecoration(
                        color: C.ink,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _StatusTime extends StatelessWidget {
  const _StatusTime();

  @override
  Widget build(BuildContext context) {
    return Text(
      '9:41',
      style: TS.s(17, FontWeight.w700, Colors.black),
    );
  }
}

class _StatusIcons extends StatelessWidget {
  const _StatusIcons();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.signal_cellular_alt, size: 18, color: Colors.black),
        SizedBox(width: 5),
        Icon(Icons.wifi, size: 18, color: Colors.black),
        SizedBox(width: 5),
        Icon(Icons.battery_full, size: 20, color: Colors.black),
      ],
    );
  }
}

class JagaMitraApp extends StatelessWidget {
  const JagaMitraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'jaga.sport Mitra',
      debugShowCheckedModeBanner: false,
      scaffoldMessengerKey: messengerKey,
      theme: buildTheme(),
      builder: _phoneFrame,
      home: const AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle(
          statusBarColor: C.surface,
          statusBarIconBrightness: Brightness.dark,
          statusBarBrightness: Brightness.light,
        ),
        child: MerchantShell(),
      ),
    );
  }
}
