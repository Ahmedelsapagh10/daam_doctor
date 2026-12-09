import 'dart:developer';

import 'package:doctor/core/cubit/language_cubit.dart';
import 'package:doctor/core/cubit/language_state.dart';
import 'package:doctor/features/add_doctor/screen/add_doctor.dart';
import 'package:doctor/features/home_screen.dart/cubit/doctor_state.dart';
import 'package:doctor/features/home_screen.dart/data/doctor_model.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:toastification/toastification.dart';

import '../../../core/constants.dart';
import '../cubit/doctor_cubit.dart';

class DoctorsScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  @override
  void initState() {
    context.read<DoctorCubit>().getDoctor();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        return BlocBuilder<DoctorCubit, DoctorState>(
          builder: (context, state) {
            var docCubit = context.read<DoctorCubit>();
            var langCubit = context.read<LanguageCubit>();
            return Scaffold(
              backgroundColor: AppConstance.scaffoldBGColor,
              appBar: AppBar(
                backgroundColor: AppConstance.scaffoldBGColor,
                actions: [
                  IconButton(
                    onPressed: () {
                      langCubit.changeLanguage(context);
                    },
                    icon: Icon(Icons.language),
                  ),
                ],
                title: Text(
                  'doctors'.tr(context: context),
                  style: TextStyle(fontSize: 22, fontFamily: 'alex'),
                ),
              ),

              body: state is DoctorLoading
                  ? Center(
                      child: CircularProgressIndicator(
                        color: AppConstance.mainColor,
                      ),
                    )
                  : docCubit.doctors.isEmpty
                  ? Center(
                      child: Column(
                        children: [
                          Text('no_docs'.tr()),
                          IconButton(
                            onPressed: () async {
                              await docCubit.getDoctor();
                            },
                            icon: Icon(Icons.refresh),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: docCubit.doctors.length,
                      itemBuilder: (context, index) {
                        var item = docCubit.doctors[index];
                        return Dismissible(
                          key: ValueKey(item),
                          secondaryBackground: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          background: Container(
                            color: Colors.blue,
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.only(right: 20),
                            child: const Icon(
                              Icons.update,
                              color: Colors.white,
                            ),
                          ),
                          onDismissed: (direction) async {
                            if (direction == DismissDirection.endToStart) {
                              docCubit.doctors.removeAt(index);
                              await docCubit.deleteDoctor(item.id, context);
                            } else {
                              //! >> add doctor
                              log('update');
                              docCubit.doctors.removeAt(index);
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AddDoctor(doctorModel: item),
                                ),
                              );
                            }
                            setState(() {});
                          },
                          child: CustomDoctorWidget(item: item),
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

class CustomDoctorWidget extends StatelessWidget {
  const new({super.key, required this.item});

  final DoctorModel item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),

        color: AppConstance.whiteColor,
      ),
      child: Row(
        children: [
          Flexible(
            fit: FlexFit.tight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: TextStyle(fontFamily: 'alex', fontSize: 22),
                ),
                Text(
                  item.specialty,
                  style: TextStyle(
                    fontFamily: 'alex',
                    fontSize: 12,
                    color: Colors.blueGrey,
                  ),
                ),
                Text(
                  item.address,
                  style: TextStyle(
                    fontFamily: 'alex',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              toastification.show(
                context: context, // optional if you use ToastificationWrapper
                title: Text(item.clientPhone),
                autoCloseDuration: const Duration(seconds: 5),
              );
            },
            icon: Icon(Icons.call, color: Colors.green),
          ),
        ],
      ),
    );
  }
}
