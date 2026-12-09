import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor/features/home_screen.dart/data/doctor_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'doctor_state.dart';

class DoctorCubit extends Cubit<DoctorState> {
  DoctorCubit() : super(DoctorInitial());

  //! get + add + update + delete

  List<DoctorModel> doctors = [];

  Future<void> getDoctor() async {
    doctors = [];
    emit(DoctorLoading());
    try {
      final firebase = FirebaseFirestore.instance.collection('doctors');

      final docs = await firebase.get();
      for (final doc in docs.docs) {
        final currentDoctor = DoctorModel.fromJson(doc.data(), doc.id);
        log('docs ${currentDoctor.name}');
        doctors.add(currentDoctor);
      }
      emit(DoctorSuccess());
    } catch (e) {
      log(e.toString());
      emit(DoctorError());
    }
  }
}
//! collections + document
