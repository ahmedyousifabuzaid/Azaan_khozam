/*
alarmAzan(alarmId, fardnumber, hour, minute, fun1, check) {
  final DateTime now = DateTime.now();

  DateTime scheduledTime = DateTime(
    now.year,
    now.month,
    now.day,
    fardnumber < 2
        ? Modal().passdatafard(
            DateTime.now().month - 1,
            DateTime.now().day - 1,
            fardnumber,
            hour,
            check,
          )
        : Modal().passdatafard(
                DateTime.now().month - 1,
                DateTime.now().day - 1,
                fardnumber,
                hour,
                check,
              ) +
              12,
    Modal().passdatafard(
      DateTime.now().month - 1,
      DateTime.now().day - 1,
      fardnumber,
      minute,
    ),
    0,
  );

  DateTime nextday = DateTime(
    now.year,
    now.month,
    now.day + 1,
    fardnumber < 2
        ? Modal().passdatafard(
            DateTime.now().month - 1,
            DateTime.now().day,
            fardnumber,
            hour,
            check,
          )
        : Modal().passdatafard(
                DateTime.now().month - 1,
                DateTime.now().day,
                fardnumber,
                hour,
                check,
              ) +
              12,
    Modal().passdatafard(
      DateTime.now().month - 1,
      DateTime.now().day,
      fardnumber,
      minute,
    ),
    0,
  );

  DateTime nextAlarm = scheduledTime;
  final int difference = nextday.difference(scheduledTime).inMinutes;
  print(scheduledTime);
  //print(DateTime.now());
  =============================
  //abdelbasetaudio();
                              // print(
                              //   modaudio.praydayHourfun(
                              //     modaudio.month - 1,
                              //     modaudio.day - 1,
                              //     myModal.checkedbox,
                              //   ),
                              // );
                              // print(
                              //   modaudio.prayMinutedayfun(
                              //     modaudio.month - 1,
                              //     modaudio.day - 1,
                              //   ),
                              // );

                              override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await alarmfun();
    });
  }

  @override
  void dispose() {
    AndroidAlarmManager.cancel(2);
    super.dispose();
  }
  =====================================
   if (navigatorKey.currentState != null) {
    final BuildContext context = navigatorKey.currentState!.context;
    final model = Provider.of<Modal>(context, listen: false);

    int hourfajr = Modalaudio().praydayHourfun(
      Modalaudio().month,
      Modalaudio().day,
      model.checkedbox,
    )[1];
    print(hourfajr);
    print(model.checkedbox);
  }
===================================
stopaudiofun() {
  // final player = AudioPlayer();
  // player.stop();
  print('stop alarm');
  //AndroidAlarmManager.cancel(2);
}

testfunciton() {}
============================
//@pragma('vm:entry-point')
// void audiofun() {
  
//   // int hourNow = DateTime.now().hour;
//   // int hourfard = 5;
//   // if (hourfard > hourNow) {
//   print(Modalaudio().prayMinutedayfun(Modalaudio().month, Modalaudio().day));
//   print(DateTime.now());
//   //   print('hourfard :$hourfard, hournow:$hourNow');
// } else {
//   print('fard go out');
// }
// }



/*

    static Future<bool> oneShot(
      Duration delay,
      int id,
      Function callback, {
      bool alarmClock = false,
      bool allowWhileIdle = false,
      bool exact = false,
      bool wakeup = false,
      bool rescheduleOnReboot = false,
    })
    ==============================================
    DateTime fajrTime = DateTime.now();
  // final int difference = nextday.difference(scheduledTime).inMinutes;
  //print(DateTime.now());

  final Duration repeatInterval = Duration(seconds: 5);

  await AndroidAlarmManager.periodic(
    repeatInterval,
    1,
    audiofun,
    startAt: fajrTime,
    exact: true,
    wakeup: true,
    rescheduleOnReboot: true,
  );
*/
========================

Future<void> alarmfajr() async {
  final BuildContext context = navigatorKey.currentState!.context;
  final model = Provider.of<Modal>(context, listen: false);

  int hourfajr = Modalaudio().praydayHourfun(
    Modalaudio().month,
    Modalaudio().day,
    model.checkedbox,
  )[0];

  int minutefajr = Modalaudio().prayMinutedayfun(
    Modalaudio().month,
    Modalaudio().day,
  )[0];

  final DateTime timeFard = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    9,
    59,
  );
  if (DateTime.now().isBefore(timeFard)) {
    print('start alarm fajr');

    await AndroidAlarmManager.oneShotAt(
      timeFard,
      0,
      callaudio,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
    );
  } else {
    print('no alarm fajr');
  }
}

Future<void> alarmZuhr() async {
  final BuildContext context = navigatorKey.currentState!.context;
  final model = Provider.of<Modal>(context, listen: false);
  int hourZuhr = Modalaudio().praydayHourfun(
    Modalaudio().month,
    Modalaudio().day,
    model.checkedbox,
  )[1];
  int minuteZuhr = Modalaudio().prayMinutedayfun(
    Modalaudio().month,
    Modalaudio().day,
  )[1];

  final DateTime timeFard = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    10,
    31,
  );
  if (DateTime.now().isBefore(timeFard)) {
    print('now start zuhr');
    await AndroidAlarmManager.oneShotAt(
      timeFard,
      1,
      callaudio,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
    );
  } else {
    print('no zuhr');
  }
}

//=============
Future<void> alarmAsr() async {
  final BuildContext context = navigatorKey.currentState!.context;
  final model = Provider.of<Modal>(context, listen: false);
  int hourAsr = Modalaudio().praydayHourfun(
    Modalaudio().month,
    Modalaudio().day,
    model.checkedbox,
  )[2];
  int minuteAsr = Modalaudio().prayMinutedayfun(
    Modalaudio().month,
    Modalaudio().day,
  )[2];

  final DateTime timeFard = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    10,
    4,
  );
  if (DateTime.now().isBefore(timeFard)) {
    print('start Asr');
    await AndroidAlarmManager.oneShotAt(
      timeFard,
      2,
      callaudio,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
    );
  } else {
    print('no asr');
  }
}

//======================
Future<void> alarmMagrib() async {
  final BuildContext context = navigatorKey.currentState!.context;
  final model = Provider.of<Modal>(context, listen: false);
  int hourMagrib = Modalaudio().praydayHourfun(
    Modalaudio().month,
    Modalaudio().day,
    model.checkedbox,
  )[3];
  int minuteMagrib = Modalaudio().prayMinutedayfun(
    Modalaudio().month,
    Modalaudio().day,
  )[3];

  final DateTime timeFard = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    hourMagrib,
    minuteMagrib,
  );
  if (DateTime.now().isBefore(timeFard)) {
    await AndroidAlarmManager.oneShotAt(
      timeFard,
      3,
      callaudio,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
    );
  }
}

//================
Future<void> alarmEsha() async {
  final BuildContext context = navigatorKey.currentState!.context;
  final model = Provider.of<Modal>(context, listen: false);
  int hourEsha = Modalaudio().praydayHourfun(
    Modalaudio().month,
    Modalaudio().day,
    model.checkedbox,
  )[4];
  int minuteEsha = Modalaudio().prayMinutedayfun(
    Modalaudio().month,
    Modalaudio().day,
  )[4];

  final DateTime timeFard = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    hourEsha,
    minuteEsha,
  );
  if (DateTime.now().isBefore(timeFard)) {
    await AndroidAlarmManager.oneShotAt(
      timeFard,
      4,
      callaudio,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
    );
  }
}
=================================
import 'dart:async';

import 'package:flutter/material.dart';

class Imagemosque extends StatefulWidget {
  const Imagemosque({super.key});

  @override
  State<Imagemosque> createState() => _ImagemosqueState();
}

class _ImagemosqueState extends State<Imagemosque> {
  late PageController _pageController;
  late Timer _timer;
  final List<String> _imagePaths = [
    'assets/Mosque1.jpg',
    'assets/qebla.jpg',
    'assets/Mosque3.jpg',
  ]; // Replace with your image paths

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);
    _timer = Timer.periodic(const Duration(seconds: 9), (Timer timer) {
      if (_pageController.hasClients) {
        int currentPage = _pageController.page!.round();
        int nextPage = (currentPage + 1) % _imagePaths.length;
        _pageController.animateToPage(
          nextPage,
          duration: const Duration(seconds: 3),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 350,
      child: PageView.builder(
        controller: _pageController,
        itemCount: _imagePaths.length,
        itemBuilder: (context, index) {
          return Image.asset(_imagePaths[index], fit: BoxFit.cover);
        },
      ),
    );
  }
}

======================================
allAlarms(0, [19], [32], modaudio.month, modaudio.day);
          allAlarms(1, [0, 19], [0, 35], modaudio.month, modaudio.day);
          allAlarms(2, [0, 0, 19], [0, 0, 37], modaudio.month, modaudio.day);

*/
