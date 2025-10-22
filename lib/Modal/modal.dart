import 'package:flutter/material.dart';
import 'package:khozam/Modal/pray_data.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Modal extends ChangeNotifier {
  bool _checkedbox = true;
  bool get checkedbox => _checkedbox;
  Future<void> saveCheckSaifi(bool saifi) async {
    _checkedbox = saifi;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('checksaifi', _checkedbox);
    notifyListeners();
  }

  Future<void> getCheckSaifi() async {
    final prefs = await SharedPreferences.getInstance();
    _checkedbox = prefs.getBool('checksaifi') ?? true;
    notifyListeners();
  }

  Modal() {
    getCheckSaifi();
  }

  final int _month = (DateTime.now().month); //رقم الشهر الحالى
  final int _day = DateTime.now().day; // اليوم الحالى
  int get month => _month;
  int get day => _day;

  passdatafard(month, day, fardnumber, hourorminut, [check]) {
    if (check == true && hourorminut == 0) {
      if (_month > 4 && _month < 11) {
        return praytime[month][day][day + 1][fardnumber][hourorminut] + 1;
      }

      return praytime[month][day][day + 1][fardnumber][hourorminut];
    } else {
      return praytime[month][day][day + 1][fardnumber][hourorminut];
    }
  }
}

class Modalaudio extends ChangeNotifier {
  bool _ison = true;
  bool get ison => _ison;
  Future<void> saveCheckAzan(bool azan) async {
    _ison = azan;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('checkazan', _ison);
    notifyListeners();
  }

  Future<void> getCheckAzan() async {
    final prefs = await SharedPreferences.getInstance();
    _ison = prefs.getBool('checkazan') ?? true;
    notifyListeners();
  }

  Modalaudio() {
    getCheckAzan();
  }

  final int _month = (DateTime.now().month); //رقم الشهر الحالى
  final int _day = DateTime.now().day; // اليوم الحالى
  int get month => _month - 1;
  int get day => _day - 1;

  List<int> praydayHourfun(month, day, check) {
    List<int> prayHourOrMinuteday = [];
    int hourorminut = 0;
    if (check == true && hourorminut == 0) {
      if (_month > 4 && _month < 11) {
        for (var i = 0; i < 5; i++) {
          prayHourOrMinuteday.add(
            praytime[month][day][day + 1][i][hourorminut] + 1,
          );
        }
      }
    } else {
      for (var i = 0; i < 5; i++) {
        prayHourOrMinuteday.add(praytime[month][day][day + 1][i][hourorminut]);
      }
    }
    return prayHourOrMinuteday;
  }

  List<int> prayMinutedayfun(month, day) {
    List<int> prayMinuteday = [];
    for (var i = 0; i < 5; i++) {
      prayMinuteday.add(praytime[month][day][day + 1][i][1]);
    }

    return prayMinuteday;
  }
}
