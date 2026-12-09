import 'package:doctor/core/cubit/language_cubit.dart';
import 'package:doctor/core/cubit/language_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants.dart';

class DoctorsScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppConstance.scaffoldBGColor,
          appBar: AppBar(
            backgroundColor: AppConstance.scaffoldBGColor,
            actions: [
              IconButton(
                onPressed: () {
                  context.read<LanguageCubit>().changeLanguage(context);
                },
                icon: Icon(Icons.language),
              ),
            ],
            title: Text(
              'الدكاترة',
              style: TextStyle(fontSize: 22, fontFamily: 'alex'),
            ),
          ),
        );
      },
    );
  }
}
