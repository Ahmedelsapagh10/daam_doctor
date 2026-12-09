import 'package:doctor/core/cubit/language_state.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(LanguageInitial());

  //!
  void changeLanguage(BuildContext context) async {
    final local = context.locale.languageCode == 'ar'
        ? Locale('en')
        : Locale('ar');

    await context.setLocale(local);
    emit(LanguageChanged());
  }
}
