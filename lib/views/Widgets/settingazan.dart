import 'package:flutter/material.dart';
import 'package:khozam/Modal/alaram_Azan.dart';
import 'package:khozam/Modal/contstant.dart';
import 'package:khozam/Modal/modal.dart';
import 'package:provider/provider.dart';

class Settingazan extends StatefulWidget {
  const Settingazan({super.key});

  @override
  State<Settingazan> createState() => _SettingazanState();
}

class _SettingazanState extends State<Settingazan> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: AppBarcolor),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Image.asset(
                    'assets/father.jpg',
                    fit: BoxFit.cover,
                    height: 100,
                    width: 100,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              child: Consumer<Modalaudio>(
                builder: (context, modaudio, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        modaudio.ison ? '  تشغيل الاذان' : 'ايقاف الاذان',
                        style: fontstyle2,
                      ),
                      Checkbox(
                        value: modaudio.ison,
                        onChanged: (bool? val) {
                          setState(() {
                            modaudio.saveCheckAzan(val!);
                          });
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
            const Divider(height: 30, color: Colors.brown, thickness: 5),
            SizedBox(
              child: Consumer<Modal>(
                builder: (context, model, child) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text('التوقيت الصيفى', style: kufi),
                      Checkbox(
                        value: model.checkedbox,
                        onChanged: (bool? val) {
                          setState(() {
                            model.saveCheckSaifi(val!);
                            if (val) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                snackmethod(
                                  const Color.fromARGB(255, 172, 26, 16),
                                  const Text(
                                    ' تم تفعيل التوقيت الصيفى',
                                    style: fontstyle2,
                                  ),
                                  SnackBarAction(
                                    label: 'انتبه',
                                    onPressed: () {},
                                  ),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                snackmethod(
                                  const Color.fromARGB(255, 21, 137, 25),
                                  const Text(
                                    ' تم الغاء التوقيت الصيفى',
                                    style: fontstyle2,
                                  ),
                                  SnackBarAction(
                                    label: 'انتبه',
                                    onPressed: () {},
                                  ),
                                ),
                              );
                            }
                          });
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
            const SizedBox(height: 40),
            const Padding(
              padding: EdgeInsets.all(15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    '   تواصل معنا .. واتس / 01004204943',
                    style: fontstyle2,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
