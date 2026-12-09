import 'package:doctor/core/constants.dart';
import 'package:doctor/core/cubit/language_cubit.dart';
import 'package:doctor/features/main/screen/main_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import 'features/home_screen.dart/cubit/doctor_cubit.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: Locale('ar'),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final local = context.locale;
    print('xxxx ${local.languageCode}');
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => LanguageCubit()),
        BlocProvider(create: (context) => DoctorCubit()),
      ],
      child: ToastificationWrapper(
        child: MaterialApp(
          title: 'app_name'.tr(),
          debugShowCheckedModeBanner: false,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
        
          theme: ThemeData(
            scaffoldBackgroundColor: AppConstance.scaffoldBGColor,
            colorScheme: .fromSeed(seedColor: AppConstance.mainColor),
          ),
        
          home: MainScreen(),
        ),
      ),
    );
  }
}
