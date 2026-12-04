import 'package:flutter/material.dart';

import '../../core/constants.dart';

class DoctorsScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstance.scaffoldBGColor,
      appBar: AppBar(
        backgroundColor: AppConstance.scaffoldBGColor,
        title: Text(
          'الدكاترة',
          style: TextStyle(fontSize: 22, fontFamily: 'alex'),
        ),
      ),
    );
  }
}
