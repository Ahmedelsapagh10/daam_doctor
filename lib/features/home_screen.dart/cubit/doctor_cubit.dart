import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor/features/home_screen.dart/data/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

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

  Future<void> addDoctor(
    String name,
    String address,
    String specialty,
    String clientPhone,
    BuildContext context,
  ) async {
    emit(DoctorAddLoading());
    try {
      final firebase = FirebaseFirestore.instance.collection('doctors');

      await firebase.add({
        "name": name,
        "address": address,
        "specialty": specialty,
        "phone": clientPhone,
      });
      emit(DoctorAddSuccess());
      toastification.show(
        context: context, // optional if you use ToastificationWrapper
        title: Text('الدكتور اتضاف بنجاح'),
        autoCloseDuration: const Duration(seconds: 5),
      );
    } catch (e) {
      log(e.toString());
      emit(DoctorAddError());
    }
    //!
  }

  Future<void> deleteDoctor(String id, BuildContext context) async {
    emit(DoctorAddLoading());
    try {
      final firebase = FirebaseFirestore.instance.collection('doctors');

      await firebase.doc(id).delete();

      emit(DoctorAddSuccess());
      toastification.show(
        context: context, // optional if you use ToastificationWrapper
        title: Text('الدكتور اتحذف بنجاح'),
        autoCloseDuration: const Duration(seconds: 5),
      );
    } catch (e) {
      log(e.toString());
      emit(DoctorAddError());
    }
    //!
  }
}
//! collections + document
