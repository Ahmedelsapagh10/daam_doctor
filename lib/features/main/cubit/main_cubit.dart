import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../add_doctor/screen/add_doctor.dart';
import '../../home_screen.dart/screen/doctors_screen.dart';
import 'main_state.dart';

class MainCubit extends Cubit<MainState> {
  MainCubit() : super(MainInitial());

  int currentIndex = 0;

  void onChangeCurrentIndex(int v) {
    currentIndex = v;
    emit(OnChangeCurrentIndexState());
  }

  List<Widget> screens = [AddDoctor(), DoctorsScreen()];
}
