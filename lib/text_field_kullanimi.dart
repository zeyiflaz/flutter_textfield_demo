import 'package:flutter/material.dart';

class TextFieldKullanimi extends StatefulWidget {
  const TextFieldKullanimi({super.key});

  @override
  State<TextFieldKullanimi> createState() => _TextFieldKullanimiState();
}

class _TextFieldKullanimiState extends State<TextFieldKullanimi> {
  bool _obscureText = true;
  int _maxline = 1;
  late TextEditingController _emailController;
  late FocusNode _emailFocusNode;
  @override
  void initState() {
    //state atamasi varsa ve bir kerelik state ise kullanilir
    super.initState();
    _emailFocusNode = FocusNode();
    _emailFocusNode.addListener(() {});
    _emailController = TextEditingController(text: "ilk değer");
    _emailController.addListener(() {
      setState(() {
        _maxline = _emailFocusNode.hasFocus ? 3 : 1;
      });
    });
  }

  @override
  void dispose() {
    //farkli sayfaya gectigimizde bellekte gereksiz yer tutmasin diye
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                _emailController.clear();
              },
              child: Text('sıfırla'),
            ),
            TextField(
              //kullanicinin klavye uzerinden veri girmesini saglar.
              focusNode: _emailFocusNode,
              controller:
                  _emailController, //bu veri tabanına cekmek kaydetmek icin
              autofocus: true, // uygulama acilinca buradan baslar
              keyboardType: TextInputType
                  .emailAddress, //klavyi ayarliyor mesela mail yazdigi icin sadece mail girilebilecek sekilde klavye geliyor.
              textInputAction:
                  TextInputAction.search, //klavyedeki tusu arama tusu yapiyor.
              maxLength: 50, //veri girilecek alani sinirlandirma
              maxLines:
                  _maxline, //veri girilecek alani buyutmek icin kac satir onu belirtiyor.
              cursorColor: Colors.black,
              readOnly:
                  false, //veri tabanindan cektiginiz bir veri vardir ve o veri sabit kalsin istiyorsunuzdur bunu kullanilsiniz.uzerinde duzenleme yapilmaz.
              decoration: InputDecoration(
                //icon: Icon(Icons.add), //ekleme ikonu ekledi ama disari ekledi.
                //prefixIcon: Icon(Icons.remove_road), //bu icine ekledi ikonu.
                suffixIcon: Icon(Icons.search), //buda sonuna ikonu ekler.
                fillColor: const Color.fromARGB(
                  255,
                  208,
                  204,
                  204,
                ), //kutu ici renk
                filled: true, // kutu ici rengi aktiflestirmek icin
                hintText: 'Email', //kutu icine yazi
                labelText: 'Email', //cerceveleyen kutu cizgisine yazi
                hintStyle: TextStyle(
                  color: Colors.grey.shade600,
                ), // kutu icindeki email giriniz yazisinin rengi
                border: OutlineInputBorder(
                  //cerceveleyen kutu sekli
                  borderRadius: BorderRadius.all(
                    Radius.circular(10),
                  ), //kutunun etrafi icin ovallik ayarlaniyor.
                ),
              ),
            ),
            SizedBox(height: 8),
            TextField(
              cursorColor: Colors.black,
              autofocus:
                  false, // burasitrue olursa uygulama calisir calismaz bu kutudan baslar
              keyboardType: TextInputType.number,
              obscureText: _obscureText, //yazilan yaziyi gizli tutuyor
              decoration: InputDecoration(
                //bu kisimda sifrenin alt kismina sifre göster gizle butonu ekliyoruz
                suffixIcon: IconButton(
                  // tiklanilabilir buton
                  icon: Icon(
                    _obscureText
                        ? Icons.visibility_off
                        : Icons.visibility, //goz ikonu ekliyoruz
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText; //durumu tersine cevirir
                    });
                  },
                ),

                fillColor: Color.fromARGB(255, 208, 204, 204),
                filled: true,
                hintText: 'şifre',
                labelText: 'password',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(10)),
                ),
              ),
            ),
            SizedBox(height: 8),
            Text(_emailController.text, style: TextStyle(fontSize: 24)),
          ],
        ),
      ),
    );
  }
}
