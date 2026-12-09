import 'package:doctor/core/constants.dart';
import 'package:flutter/material.dart';

import '../../../core/widgets/custom_text_field.dart';

class AddDoctor extends StatefulWidget {
  const new({super.key});

  @override
  State<AddDoctor> createState() => _AddDoctorState();
}

class _AddDoctorState extends State<AddDoctor> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: AppConstance.scaffoldBGColor,
      appBar: AppBar(
        backgroundColor: AppConstance.scaffoldBGColor,
        title: Text(
          'إضافة دكتور',
          style: TextStyle(fontSize: 22, fontFamily: 'alex'),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'اكتب بيانات العياده اللي هتظهر في الدليل',

                style: TextStyle(
                  color: AppConstance.mainColor,

                  fontFamily: 'alex',
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 8),
              CustomTextField(
                title: 'الاسم',
                label: 'د.احمد كمال',
                keyboardType: TextInputType.text,

                errorMsg: 'من فضلك ادخل اسم الدكتور',
              ),
              CustomTextField(
                title: 'التخصص',
                keyboardType: TextInputType.text,
                label: 'دكتور انف واذن',
                errorMsg: 'من فضلك ادخل اسم التخصص',
              ),
              CustomTextField(
                title: 'المدينة',
                label: 'المنوفيه شبين الكوم',
                keyboardType: TextInputType.streetAddress,

                errorMsg: 'من فضلك ادخل اسم المدينة',
              ),
              CustomTextField(
                keyboardType: TextInputType.phone,
                title: 'رقم العياده',
                label: '01201709414',
                errorMsg: 'من فضلك ادخل رقم العياده',
              ),
              SizedBox(height: 8),

              InkWell(
                onTap: () {
                  //!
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
                    'حفظ الدكتور',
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
  }
}
