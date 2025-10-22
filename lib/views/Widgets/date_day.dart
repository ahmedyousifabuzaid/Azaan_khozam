import 'package:flutter/material.dart';
import 'package:khozam/Modal/contstant.dart';
import 'package:khozam/Modal/pray_data.dart';

class Date_day extends StatefulWidget {
  const Date_day({super.key});

  @override
  State<Date_day> createState() => _Date_dayState();
}

class _Date_dayState extends State<Date_day> {
  NowDateTime nowDateTime = NowDateTime();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('${DateTime.now().year}', style: fontstyle2), //  السنة
        SizedBox(width: 5),
        Text(nowDateTime.livedatetime[1], style: fontstyle2), // الشهر
        SizedBox(width: 5),
        Text('${DateTime.now().day}', style: fontstyle2), //يوم الشهر

        SizedBox(width: 19),
        Text(nowDateTime.livedatetime[0], style: fontstyle), //   الثلاثاء
      ],
    );
  }
}
