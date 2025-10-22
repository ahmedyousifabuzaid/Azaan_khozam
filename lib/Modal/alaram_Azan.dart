import 'package:android_alarm_manager_plus/android_alarm_manager_plus.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

late AudioPlayer player;

@pragma('vm:entry-point')
Future<void> allAlarms(
  int indexpray,

  prayhour,
  prayminute, [
  bool? check,
]) async {
  int hourfard = prayhour[indexpray];

  if (indexpray == 1 && hourfard > 12) {
    hourfard = hourfard + 12;
  }
  if (indexpray > 1) {
    hourfard = hourfard + 12;
  }
  int minutefard = prayminute[indexpray];
  final DateTime timeFard = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    DateTime.now().day,
    hourfard,
    minutefard,
  );
  print(prayhour);
  print(prayminute);

  print('indexpray $indexpray');
  print(DateTime.now());
  print(timeFard);

  if (DateTime.now().isBefore(timeFard)) {
    print('start alarm number $indexpray');

    await AndroidAlarmManager.oneShotAt(
      timeFard,
      indexpray,
      playaudio,
      exact: true,
      wakeup: true,
      rescheduleOnReboot: true,
    );
  } else {
    print('no alarm $indexpray');
  }
}

//==============================================
Future<void> stop(idalarm) async {
  await AndroidAlarmManager.oneShot(
    const Duration(microseconds: 0),
    idalarm,
    stopaudio,
    exact: true,
    wakeup: true,
    rescheduleOnReboot: true,
  );
}

@pragma('vm:entry-point')
Future<void> playaudio() async {
  player = AudioPlayer();
  await player.setAsset('assets/souti.mp3');
  player.play();
}

@pragma('vm:entry-point')
Future<void> cancelAlaram() async {
  await AndroidAlarmManager.cancel(1);
  await AndroidAlarmManager.cancel(2);
  await AndroidAlarmManager.cancel(3);
  await AndroidAlarmManager.cancel(4);
  await AndroidAlarmManager.cancel(5);
}

@pragma('vm:entry-point')
Future<void> stopaudio() async {
  try {
    await player.stop();
    await player.dispose();
  } catch (LateInitializationError) {}
}

//دالة ظهور رسالة التوقيت الصيفى ورسالة تاكيد تشغيل الاذان
SnackBar snackmethod(Color backGround, Text con, [SnackBarAction? action]) {
  return SnackBar(backgroundColor: backGround, content: con, action: action);
}
