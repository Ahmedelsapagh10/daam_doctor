import 'package:doctor/core/constants.dart';
import 'package:doctor/features/home_screen.dart/cubit/doctor_cubit.dart';
import 'package:doctor/features/home_screen.dart/cubit/doctor_state.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/custom_text_field.dart';

class AddDoctor extends StatefulWidget {
  const new({super.key});

  @override
  State<AddDoctor> createState() => _AddDoctorState();
}

class _AddDoctorState extends State<AddDoctor> {
  final _nameController = TextEditingController();
  final _specialtyController = TextEditingController();
  final _addressController = TextEditingController();
  final _clinicPhoneNumberController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DoctorCubit, DoctorState>(
      builder: (context, state) {
        var cubit = context.read<DoctorCubit>();
        return Scaffold(
          // backgroundColor: AppConstance.scaffoldBGColor,
          appBar: AppBar(
            backgroundColor: AppConstance.scaffoldBGColor,
            title: Text(
              'add_doctor'.tr(context: context),
              style: TextStyle(fontSize: 22, fontFamily: 'alex'),
            ),
          ),

          body: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'clinic_details_hint'.tr(context: context),

                    style: TextStyle(
                      color: AppConstance.mainColor,

                      fontFamily: 'alex',
                      fontSize: 14,
                    ),
                  ),
                  SizedBox(height: 8),
                  CustomTextField(
                    controller: _nameController,
                    title: 'doctor_name'.tr(context: context),
                    label: 'doctor_name_hint'.tr(context: context),
                    keyboardType: TextInputType.text,

                    errorMsg: 'doctor_name_required'.tr(context: context),
                  ),
                  CustomTextField(
                    controller: _specialtyController,
                    title: 'specialty'.tr(context: context),
                    keyboardType: TextInputType.text,
                    label: 'specialty_hint'.tr(context: context),
                    errorMsg: 'specialty_required'.tr(context: context),
                  ),
                  CustomTextField(
                    controller: _addressController,
                    title: 'city'.tr(context: context),
                    label: 'city_hint'.tr(context: context),
                    keyboardType: TextInputType.streetAddress,

                    errorMsg: 'city_required'.tr(context: context),
                  ),
                  CustomTextField(
                    controller: _clinicPhoneNumberController,
                    keyboardType: TextInputType.phone,
                    title: 'clinic_phone'.tr(context: context),
                    label: '01201709414',
                    errorMsg: 'clinic_phone_required'.tr(context: context),
                  ),
                  SizedBox(height: 8),

                  InkWell(
                    onTap: () async {
                      //!
                      if (_formKey.currentState!.validate()) {
                        //! add
                        await cubit.addDoctor(
                          _nameController.text,
                          _addressController.text,
                          _specialtyController.text,
                          _clinicPhoneNumberController.text,
                          context,
                        );
                        _nameController.clear();
                        _addressController.clear();
                        _specialtyController.clear();
                        _clinicPhoneNumberController.clear();
                      }
                    },
                    child: Container(
                      padding: EdgeInsets.all(12),
                      width: double.infinity,
                      margin: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppConstance.mainColor,
                      ),
                      child: Text(
                        'save_doctor'.tr(context: context),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppConstance.whiteColor,

                          fontFamily: 'alex',
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
