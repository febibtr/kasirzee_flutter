import 'package:flutter/material.dart';
import 'masuk.dart';

class DaftarAkun extends StatefulWidget {
  @override
  State<DaftarAkun> createState() => _DaftarAkunState();
}

class _DaftarAkunState extends State<DaftarAkun> {
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmPassController = TextEditingController();
  final _noHpController = TextEditingController();

  bool? isNamaEmpty;
  bool? isEmailEmpty;
  bool? isPassEmpty;
  bool? isConfirmPassEmpty;
  bool? isNoHpEmpty;
  bool? isPassMismatch;

  String signUpMessage = "";
  Color? alertColor;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          children: [
            Text(
              'Daftar Sekarang',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              
            ),
            SizedBox(height: 20),
            Text(
              "Sudah memiliki akun?",
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Masuk()),
                );
              },
              child: Text(
                'Masuk Sekarang',
                style: TextStyle(color: Colors.blue),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Masuk()),
                    );
                  },
                  child: Text(
                    'Masuk',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                SizedBox(width: 20),
                Text(
                  'Daftar',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
            SizedBox(height: 5),
            // Input Nama
            TextField(
              controller: _namaController,
              decoration: InputDecoration(
                labelText: "Nama",
              ),
            ),
            SizedBox(height: 20),
            // Input Email
            TextField(
              controller: _emailController,
              decoration: InputDecoration(
                labelText: "Email",
              ),
            ),
            SizedBox(height: 20),
            // Input Nomor Handphone
            TextField(
              controller: _noHpController,
              decoration: InputDecoration(
                labelText: "Nomor Handphone",
                prefixText: '+62 ',
              ),
              keyboardType: TextInputType.phone,
            ),
            SizedBox(height: 20),
            // Input Password
            TextField(
              controller: _passController,
              obscureText: true,
              decoration: InputDecoration(
                  labelText: "Sandi", suffixIcon: Icon(Icons.visibility)),
            ),
            SizedBox(height: 20),
            // Input Confirm Password
            TextField(
              controller: _confirmPassController,
              obscureText: true,
              decoration: InputDecoration(
                  labelText: "Konfirmasi Sandi",
                  suffixIcon: Icon(Icons.visibility)),
            ),
            SizedBox(height: 20),
            Text(
              signUpMessage,
              style: TextStyle(color: alertColor),
            ),
            // Tombol Daftar
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(),
                ),
                onPressed: () {
                  var namaValue = _namaController.text;
                  var emailValue = _emailController.text;
                  var passValue = _passController.text;
                  var confirmPassValue = _confirmPassController.text;
                  var noHpValue = _noHpController.text;

                  setState(() {
                    isNamaEmpty = namaValue.isEmpty;
                    isEmailEmpty = emailValue.isEmpty;
                    isPassEmpty = passValue.isEmpty;
                    isConfirmPassEmpty = confirmPassValue.isEmpty;
                    isNoHpEmpty = noHpValue.isEmpty;
                    isPassMismatch = passValue != confirmPassValue;

                    if (isNamaEmpty == true &&
                        isEmailEmpty == true &&
                        isPassEmpty == true &&
                        isConfirmPassEmpty == true &&
                        isNoHpEmpty == true) {
                      signUpMessage = "Semua kolom harus diisi!";
                      alertColor = Colors.red;
                    } else if (isNamaEmpty == true) {
                      signUpMessage = "Nama belum diisi!";
                      alertColor = Colors.red;
                    } else if (isEmailEmpty == true) {
                      signUpMessage = "Email belum diisi!";
                      alertColor = Colors.red;
                    } else if (isNoHpEmpty == true) {
                      signUpMessage = "Nomor Handphone belum diisi!";
                      alertColor = Colors.red;
                    } else if (isPassEmpty == true) {
                      signUpMessage = "Password belum diisi!";
                      alertColor = Colors.red;
                    } else if (isConfirmPassEmpty == true) {
                      signUpMessage = "Konfirmasi Password belum diisi!";
                      alertColor = Colors.red;
                    } else if (isPassMismatch == true) {
                      signUpMessage =
                          "Password dan Konfirmasi Password tidak cocok!";
                      alertColor = Colors.red;
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Masuk()),
                      );
                    }
                  });
                },
                child: Text(
                  "Daftar",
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
          ],
        ),
      ),
    );
  }
}
