import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:islami_c14/Onboarding%20_Screens/onboarding_screen.dart';
import 'package:islami_c14/style/prefs_manager.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await PrefsManager.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(500, 950),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const OnboardingScreen(),
          theme: ThemeData(
            navigationBarTheme: NavigationBarThemeData(
              labelTextStyle: MaterialStateTextStyle.resolveWith(
                (State) =>
                    const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        );
      },
    );
  }
}
