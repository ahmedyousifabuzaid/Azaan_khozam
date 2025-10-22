import 'package:flutter/material.dart';
import 'package:khozam/Modal/alaram_Azan.dart';
import 'package:khozam/Modal/modal.dart';
import 'package:khozam/main.dart';
import 'package:provider/provider.dart';

class Timersfard extends StatefulWidget {
  const Timersfard({super.key});

  @override
  State<Timersfard> createState() => _TimersfardState();
}

class _TimersfardState extends State<Timersfard> {
  @override
  void initState() {
    super.initState();
    cancelAlaram();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (navigatorKey.currentState != null) {
        final BuildContext context = navigatorKey.currentState!.context;
        final model = Provider.of<Modal>(context, listen: false);
        final modaudio = Provider.of<Modalaudio>(context, listen: false);
        if (modaudio.ison) {
          for (int i = 0; i < 5; i++) {
            allAlarms(
              i, //رقم العنصر فى المصفوفات ,id alarm
              modaudio.praydayHourfun(
                // مصفوفة ساعات الصلاة
                modaudio.month,
                modaudio.day,
                model.checkedbox,
              ),
              modaudio.prayMinutedayfun(
                modaudio.month,
                modaudio.day,
              ), //مصفوفة دقائق الصلاة
            );
          }
        }
      }
    });
  }

  @override
  void dispose() {
    cancelAlaram();
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.shrink();
  }
}
