import 'package:flutter/material.dart';
import 'package:khozam/Modal/auth.dart';
import 'package:khozam/Modal/contstant.dart';
import 'package:khozam/views/Pages/home.dart';

class LoginPage extends StatelessWidget {
  final TextEditingController _controller = TextEditingController();

  LoginPage({super.key});
  dispose() {
    _controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldcolor,
      appBar: AppBar(
        backgroundColor: AppBarcolor,
        title: Center(
          child: const Text('بسم الله الرحمن الرحيم', style: Marhey),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'اكتب الكود المرسل',
                border: OutlineInputBorder(),
              ),
              style: kufi,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () async {
                String password =
                    '${(DateTime.now().hour).toString()}${(DateTime.now().hour + 1).toString()}';

                if (password == _controller.text) {
                  AuthService authService = AuthService();
                  authService.saveLogin(true);

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => Home()),
                  );
                } else {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('كود الدخول غير صحيح', style: fontstyle2),
                      ),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppBarcolor),
              child: const Text(
                'دخول',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                ),
              ),
            ),
            SizedBox(height: 150),
            Text('تواصل معنا ... واتس : 01004204943'),
          ],
        ),
      ),
    );
  }
}
