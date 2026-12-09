import 'package:doctor/core/constants.dart';
import 'package:doctor/features/main/cubit/main_cubit.dart';
import 'package:doctor/features/main/cubit/main_state.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MainCubit(),
      child: BlocBuilder<MainCubit, MainState>(
        builder: (context, state) {
          var cubit = context.read<MainCubit>();
          return Scaffold(
            body: cubit.screens[cubit.currentIndex],

            bottomNavigationBar: BottomNavigationBar(
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.add),
                  label: 'add'.tr(context: context),
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person),
                  label: 'doctors'.tr(context: context),
                ),
              ],
              selectedItemColor: AppConstance.mainColor,
              currentIndex: cubit.currentIndex,
              onTap: (value) {
                cubit.onChangeCurrentIndex(value);
              },
            ),
          );
        },
      ),
    );
  }
}
