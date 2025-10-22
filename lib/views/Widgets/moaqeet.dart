import 'package:flutter/material.dart';
import 'package:khozam/Modal/contstant.dart';
import 'package:khozam/Modal/modal.dart';
import 'package:provider/provider.dart';

class Moaqeet extends StatefulWidget {
  const Moaqeet({super.key});

  @override
  State<Moaqeet> createState() => _MoaqeetState();
}

class _MoaqeetState extends State<Moaqeet> {
  //NowDateTime nowDateTime = NowDateTime();

  @override
  Widget build(BuildContext context) {
    return Consumer<Modal>(
      builder: (context, model, child) {
        return Column(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              textDirection: TextDirection.rtl,
              children: [
                Fard(
                  fard: 'الفجر',
                  hourFard: model.passdatafard(
                    model.month - 1,
                    model.day - 1,
                    0,
                    0,
                    model.checkedbox,
                  ),

                  minuteFard: model.passdatafard(
                    model.month - 1,
                    model.day - 1,
                    0,
                    1,
                  ),
                ),
                SizedBox(width: 8),
                Fard(
                  fard: 'الظهر',
                  hourFard: model.passdatafard(
                    model.month - 1,
                    model.day - 1,
                    1,
                    0,
                    model.checkedbox,
                  ),
                  minuteFard: model.passdatafard(
                    model.month - 1,
                    model.day - 1,
                    1,
                    1,
                  ),
                ),
                SizedBox(width: 8),
                Fard(
                  fard: 'العصر',
                  hourFard: model.passdatafard(
                    model.month - 1,
                    model.day - 1,
                    2,
                    0,
                    model.checkedbox,
                  ),
                  minuteFard: model.passdatafard(
                    model.month - 1,
                    model.day - 1,
                    2,
                    1,
                  ),
                ),
                SizedBox(width: 8),
              ],
            ),

            SizedBox(height: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              textDirection: TextDirection.rtl,
              children: [
                Fard(
                  fard: 'المغرب',
                  hourFard: model.passdatafard(
                    model.month - 1,
                    model.day - 1,
                    3,
                    0,
                    model.checkedbox,
                  ),
                  minuteFard: model.passdatafard(
                    model.month - 1,
                    model.day - 1,
                    3,
                    1,
                  ),
                ),
                SizedBox(width: 8),
                Fard(
                  fard: 'العشاء',
                  hourFard: model.passdatafard(
                    model.month - 1,
                    model.day - 1,
                    4,
                    0,
                    model.checkedbox,
                  ),
                  minuteFard: model.passdatafard(
                    model.month - 1,
                    model.day - 1,
                    4,
                    1,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class Fard extends StatefulWidget {
  final String fard;
  final int hourFard;
  final int minuteFard;

  const Fard({
    super.key,
    required this.fard,

    required this.hourFard,
    required this.minuteFard,
  });

  @override
  State<Fard> createState() => _FardState();
}

class _FardState extends State<Fard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppBarcolor,
      ),
      height: 90,
      width: 90,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(widget.fard, style: fard_text),
          ),
          SizedBox(height: 3),

          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              '${widget.hourFard} :${widget.minuteFard}',
              style: fard_time,
            ),
          ),
        ],
      ),
    );
  }
}
