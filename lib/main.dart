import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:clip_squeeze/constants/app_theme.dart';
import 'package:clip_squeeze/providers/compression_provider.dart';
import 'package:clip_squeeze/providers/theme_provider.dart';
import 'package:clip_squeeze/providers/video_provider.dart';
import 'package:clip_squeeze/screens/splash/splash_screen.dart';
import 'package:clip_squeeze/utils/nav.dart';
import 'package:clip_squeeze/utils/size_config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
    ),
  );

  runApp(const ClipSqueezeApp());
}

class ClipSqueezeApp extends StatelessWidget {
  const ClipSqueezeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return OrientationBuilder(
          builder: (context, orientation) {
            SizeConfig().init(constraints, orientation);

            return MultiProvider(
              providers: [
                ChangeNotifierProvider(create: (_) => ThemeProvider()),
                ChangeNotifierProvider(create: (_) => VideoProvider()),
                ChangeNotifierProvider(create: (_) => CompressionProvider()),
              ],
              child: Consumer<ThemeProvider>(
                builder: (context, themeProvider, child) {
                  return MaterialApp(
                    title: 'ClipSqueeze',
                    debugShowCheckedModeBanner: false,
                    navigatorKey: Nav.key,
                    theme: AppTheme.lightTheme,
                    darkTheme: AppTheme.darkTheme,
                    themeMode: themeProvider.themeMode,
                    home: const SplashScreen(),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
