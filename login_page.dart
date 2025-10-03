import 'package:aidental/screens/forgotpassword.dart';
import 'package:aidental/screens/ilksayfa.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

import 'register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _rememberMe = false;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  void _login() async {
    HapticFeedback.vibrate();
    await Future.delayed(const Duration(milliseconds: 500));

    String email = _emailController.text.trim();
    String password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showMessage('Lütfen email ve parola giriniz.');
      return;
    }

    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      _showMessage('Giriş Yapıldı: $email');
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const IlkSayfam()));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        _showMessage('Böyle bir hesap yok, lütfen kayıt olunuz.');
      } else if (e.code == 'wrong-password') {
        _showMessage('Yanlış parola girdiniz.');
      } else if (e.code == 'invalid-email') {
        _showMessage('Geçersiz email adresi.');
      } else {
        _showMessage('Hata: ${e.message}');
      }
    } catch (e) {
      _showMessage('Beklenmedik hata oluştu.');
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          double width = constraints.maxWidth;
          double height = constraints.maxHeight;
          double scale = width / 375.0;

          return Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF30CFD0), Color(0xFF330867)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20 * scale, vertical: 16 * scale),
                child: ListView(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 20 * scale, vertical: 16 * scale),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(30 * scale),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 10 * scale,
                            offset: Offset(0, 5 * scale),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'DENTAI',
                            style: GoogleFonts.poppins(
                              fontSize: 32 * scale,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 2,
                            ),
                          ),
                          SizedBox(width: 16 * scale),
                          Image.asset(
                            'resimlerim/tooth_icon.png',
                            height: 44 * scale,
                            width: 44 * scale,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 40 * scale),
                    Container(
                      padding: EdgeInsets.all(20 * scale),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30 * scale),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 15 * scale,
                            offset: Offset(0, 8 * scale),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          TextField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            style: TextStyle(color: Colors.black87, fontSize: 18 * scale),
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.email_outlined, color: Colors.grey, size: 24 * scale),
                              labelText: 'Email',
                              labelStyle: TextStyle(color: Colors.grey, fontSize: 16 * scale),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20 * scale),
                                borderSide: const BorderSide(color: Colors.blueGrey, width: 2),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20 * scale),
                                borderSide: const BorderSide(color: Color(0xFF1976D2), width: 3),
                              ),
                              filled: true,
                              fillColor: Colors.grey.shade100,
                            ),
                          ),
                          SizedBox(height: 25 * scale),
                          TextField(
                            controller: _passwordController,
                            obscureText: true,
                            style: TextStyle(color: Colors.black87, fontSize: 18 * scale),
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.lock_outline, color: Colors.grey, size: 24 * scale),
                              labelText: 'Parola',
                              labelStyle: TextStyle(color: Colors.grey, fontSize: 16 * scale),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20 * scale),
                                borderSide: const BorderSide(color: Colors.blueGrey, width: 2),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20 * scale),
                                borderSide: const BorderSide(color: Color(0xFF1976D2), width: 3),
                              ),
                              filled: true,
                              fillColor: Colors.grey.shade100,
                            ),
                          ),
                          SizedBox(height: 28 * scale),
                          SizedBox(
                            width: double.infinity,
                            height: 60 * scale,
                            child: ElevatedButton.icon(
                              onPressed: _login,
                              icon: Icon(FontAwesomeIcons.rightToBracket, color: Colors.white, size: 24 * scale),
                              label: Text(
                                'Giriş Yap',
                                style: GoogleFonts.poppins(
                                  fontSize: 22 * scale,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF1976D2),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20 * scale)),
                                elevation: 6,
                              ),
                            ),
                          ),
                          SizedBox(height: 14 * scale),
                          Center(
                            child: TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => const ForgotPasswordPage()),
                                );
                              },
                              child: Text(
                                'Şifremi Unuttum',
                                style: GoogleFonts.poppins(
                                  fontSize: 14 * scale,
                                  color: Colors.blue,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Checkbox(
                                value: _rememberMe,
                                onChanged: (value) {
                                  setState(() {
                                    _rememberMe = value ?? false;
                                  });
                                },
                                activeColor: Colors.lightBlueAccent,
                                checkColor: Colors.white,
                              ),
                              Text('Beni Hatırla', style: TextStyle(color: Colors.black87, fontSize: 16 * scale)),
                            ],
                          ),
                          SizedBox(height: 20 * scale),
                          Row(
                            children: [
                              Expanded(child: Divider(color: Colors.grey[400], thickness: 1)),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 12 * scale),
                                child: Text('veya', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                              ),
                              Expanded(child: Divider(color: Colors.grey[400], thickness: 1)),
                            ],
                          ),
                          SizedBox(height: 20 * scale),
                          Row(
                            children: [
                              Expanded(
                                child: SizedBox(
                                  height: 60 * scale,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(builder: (context) => const RegisterPage()),
                                      );
                                    },
                                    icon: Icon(FontAwesomeIcons.userPlus, color: Colors.white, size: 22 * scale),
                                    label: Text(
                                      'Kayıt Ol',
                                      style: GoogleFonts.poppins(
                                        fontSize: 20 * scale,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF388E3C),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20 * scale)),
                                      elevation: 6,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: 18 * scale),
                              Expanded(
                                child: SizedBox(
                                  height: 60 * scale,
                                  child: ElevatedButton.icon(
                                    onPressed: () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(const SnackBar(content: Text('Çıkış Yap tıklandı')));
                                    },
                                    icon: Icon(
                                      FontAwesomeIcons.rightFromBracket,
                                      color: Colors.white,
                                      size: 22 * scale,
                                    ),
                                    label: Text(
                                      'Çıkış Yap',
                                      style: GoogleFonts.poppins(
                                        fontSize: 20 * scale,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFD32F2F),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20 * scale)),
                                      elevation: 6,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
