import 'package:flutter/material.dart';
import 'package:kasir/daftar_login/lupa_sandi.dart';
import 'package:kasir/management/menu_utama.dart';

class Masuk extends StatefulWidget {
  Masuk({super.key});

  @override
  State<Masuk> createState() => _MasukState();
}

class _MasukState extends State<Masuk> {
  final _emailController = TextEditingController();
  final _passController = TextEditingController();

  bool? isEmailWrong;
  bool? isPassWrong;
  bool? isEmailEmpty;
  bool? isPassEmpty;

  // Data Email dan password
  final String correctEmail = '1';
  final String correctPassword = '1';

  String loginMessage = "";
  Color? alertColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(40),
        child: Column(children: [
          Text(
            'Masuk Sekarang',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Belum memiliki akun?'),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'Daftar Sekarang',
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Masuk',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  decoration: TextDecoration.underline,
                ),
              ),
              SizedBox(width: 20),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: Text(
                  'Daftar',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
          SizedBox(height: 5),
          // Input Email
          TextField(
            controller: _emailController,
            decoration: InputDecoration(
              labelText: "Email",
            ),
          ),
          SizedBox(height: 30),
          // Input Password
          TextField(
            controller: _passController,
            obscureText: true,
            decoration: InputDecoration(
                labelText: "Sandi", suffixIcon: Icon(Icons.visibility)),
          ),
          SizedBox(
          ),
          Text(
            loginMessage,
            style: TextStyle(color: alertColor),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => LupaSandi()),
                );
              },
              child: Text(
                'Lupa Sandi',
                style: TextStyle(color: Colors.blue),
              ),
            ),
          ),
          SizedBox(height: 20),
          // Tombol Login
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                shape: RoundedRectangleBorder(),
              ),
              onPressed: () {
                var emailValue = _emailController.text;
                var passValue = _passController.text;

                setState(() {
                  isEmailEmpty = emailValue.isEmpty;
                  isPassEmpty = passValue.isEmpty;

                  isEmailWrong = emailValue != correctEmail && !isEmailEmpty!;
                  isPassWrong = passValue != correctPassword && !isPassEmpty!;

                  if (isEmailEmpty == true && isPassEmpty == true) {
                    loginMessage = "Email & Sandi belum diisi!";
                    alertColor = Colors.red;
                  } else if (isEmailWrong == true && isPassWrong == true) {
                    loginMessage = "Email & Sandi tidak cocok";
                    alertColor = Colors.red;
                  } else if (isEmailEmpty == true) {
                    loginMessage = "Email belum diisi!";
                    alertColor = Colors.red;
                  } else if (isPassEmpty == true) {
                    loginMessage = "Sandi belum diisi!";
                    alertColor = Colors.red;
                  } else if (isEmailWrong == true) {
                    loginMessage = "Email tidak cocok!";
                    alertColor = Colors.red;
                  } else if (isPassWrong == true) {
                    loginMessage = "Sandi salah!";
                    alertColor = Colors.red;
                  } else {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MenuUtama()),
                    );
                  }
                });
              },
              child: Text(
                "Masuk",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Text(
            "Atau masuk dengan",
          ),
          GestureDetector(
            onTap: () {
              print("Image button clicked");
            },
            child: Image.asset(
              'assets/images/logo_google.png',
              width: 50,
              height: 50,
            ),
          ),
          SizedBox(height: 10),
          Image.asset(
            'assets/images/ilustrasi.png',
          )
        ]),
      ),
    );
  }
}
