import 'package:flutter/material.dart';
import 'package:khozam/Modal/alaram_Azan.dart';
import 'package:khozam/Modal/contstant.dart';
import 'package:khozam/Modal/modal.dart';
import 'package:provider/provider.dart';

class Buttons extends StatefulWidget {
  const Buttons({super.key});

  @override
  State<Buttons> createState() => _ButtonsState();
}

class _ButtonsState extends State<Buttons> {
  @override
  Widget build(BuildContext context) {
    final model = Provider.of<Modal>(context, listen: false);
    final modaudio = Provider.of<Modalaudio>(context, listen: false);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.all(10),
          child: SizedBox(
            width: 200,
            child: TextButton.icon(
              label: Padding(
                padding: const EdgeInsets.only(left: 30),
                child: Text(
                  'مسجد المعلا',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 255, 255, 255),
                  ),
                ),
              ),

              icon: Icon(Icons.volume_off_sharp, color: Colors.white),
              style: TextButton.styleFrom(
                backgroundColor: Color.fromRGBO(33, 63, 145, 1),
              ),
              onPressed: () {
                if (modaudio.ison) {
                  stop(0); //stop five  alarm fard have any idalarm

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
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    snackmethod(
                      const Color.fromARGB(255, 45, 78, 174),
                      Text(' الرجاء تفعيل الاذان', style: fontstyle2),
                    ),
                  );
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}
