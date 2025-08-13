import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';

class TextFormFieldKullanimi extends StatefulWidget {
  const TextFormFieldKullanimi({super.key});

  @override
  State<TextFormFieldKullanimi> createState() => _TextFormFieldKullanimiState();
}

class _TextFormFieldKullanimiState extends State<TextFormFieldKullanimi> {
  bool _obscureText = true;
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Form(
        key: _formkey,
        child: Column(
          children: [
            TextFormField(
              autovalidateMode: AutovalidateMode
                  .onUserInteraction, // yeterli deger verilmedigindeki uyari
              validator: (value) {
                //kullanicidan aldigi veriyi kontrol etmek icin :
                if (value!.length < 6) {
                  return "username en az 6 karakter olmalı";
                } else {
                  return null;
                }
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'username',
                hintText: 'username giriniz',
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              keyboardType: TextInputType.emailAddress,
              autovalidateMode: AutovalidateMode
                  .onUserInteraction, // kutunun icindeyken uyari vermiyor fakat baska yere bakinca uyari veriyor
              validator: (value) {
                if (!EmailValidator.validate(value!)) {
                  // burada onceden yukledigimiz email-validator paketini kullaniyoruz bu paket sayesinde mail olması gerektigi yazılmazsa hata veriyor true yada false deger dondurur.
                  return "geçerli bir mail adresi giriniz.";
                } else {
                  return null;
                }
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'email',
                hintText: 'email giriniz',
              ),
            ),
            SizedBox(height: 10),
            TextFormField(
              obscureText: _obscureText, //sifre karakterleri gizli oluyor
              keyboardType: TextInputType.emailAddress,
              autovalidateMode: AutovalidateMode
                  .onUnfocus, // kutunun icindeyken uyari vermiyor fakat baska yere bakinca uyari veriyor
              validator: (value) {
                if (value!.length < 6) {
                  // burada onceden yukledigimiz email-validator paketini kullaniyoruz bu paket sayesinde mail olması gerektigi yazılmazsa hata veriyor true yada false deger dondurur.
                  return "şifre 6 karakterden fazla olmalı.";
                } else {
                  return null;
                }
              },
              decoration: InputDecoration(
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                ),
                border: OutlineInputBorder(),
                labelText: 'password',
                hintText: 'password',
              ),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  onPressed: () {
                    //bunun icin _formkey olusturduk ve bu _formkey butun form degerlerini icinde tuttu boylece hepsine mudahale edebildik.
                    _formkey.currentState!.reset();
                  },
                  child: Text('Temizle'),
                ),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    //bunun icin _formkey olusturduk ve bu _formkey butun form degerlerini icinde tuttu boylece hepsine mudahale edebildik.
                    bool sonuc = _formkey.currentState!.validate();
                    if (sonuc) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Tüm veriler dolduruldu'),
                        ), //snackbar: alt tarafa bilgi cubugu geliyor.
                      );
                      
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.red,
                          content: Text('Tüm veriler doldurulmadı!'),
                        ),
                      );
                    }
                  },
                  child: Text('kaydet'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
