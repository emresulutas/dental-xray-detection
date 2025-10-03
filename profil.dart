import 'package:aidental/screens/anasayfa.dart';
import 'package:aidental/screens/ilksayfa.dart';
import 'package:aidental/screens/login_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

class YeniFormSayfasi extends StatelessWidget {
  const YeniFormSayfasi({super.key});

  void _showMapDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text("Yakındaki Diş Hastaneleri"),
          content: const Text("Google Haritalar'da açmak istiyor musunuz?"),
          actions: [
            TextButton(
              child: const Text("İptal"),
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
              child: const Text("Haritada Aç"),
              onPressed: () async {
                final Uri url = Uri.parse('https://www.google.com/maps/search/yakın+diş+hastaneleri/');
                Navigator.of(dialogContext).pop();

                if (await canLaunchUrl(url)) {
                  await launchUrl(url, mode: LaunchMode.externalApplication);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Harita açılamıyor.")));
                }
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double scale = width / 375.0;

        int selectedIndex = 2;

        return Scaffold(
          backgroundColor: const Color(0xFF48D1CC),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.only(bottom: 16 * scale),
                    child: Column(
                      children: [
                        SizedBox(height: 6 * scale),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16 * scale),
                          child: Container(
                            width: double.infinity,
                            margin: EdgeInsets.symmetric(vertical: 22 * scale),
                            padding: EdgeInsets.symmetric(horizontal: 19 * scale, vertical: 20 * scale),
                            decoration: BoxDecoration(
                              color: const Color(0xFF00BFA5),
                              borderRadius: BorderRadius.circular(30 * scale),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blue.shade300,
                                  blurRadius: 10 * scale,
                                  offset: Offset(0, 6 * scale),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'DENTAI',
                                    style: GoogleFonts.poppins(
                                      fontSize: 28 * scale,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      letterSpacing: 2,
                                    ),
                                  ),
                                  SizedBox(width: 12 * scale),
                                  Image.asset(
                                    'resimlerim/tooth_icon.png',
                                    height: 40 * scale,
                                    width: 40 * scale,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.symmetric(horizontal: 20 * scale),
                          padding: EdgeInsets.all(20 * scale),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25 * scale),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.teal.shade200,
                                blurRadius: 10 * scale,
                                offset: Offset(0, 5 * scale),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Hakkımızda',
                                style: TextStyle(
                                  fontSize: 22 * scale,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF00796B),
                                ),
                              ),
                              SizedBox(height: 10 * scale),
                              Text(
                                'DentAI, röntgenler üzerinden diş problemlerini tespit etmek için geliştirilen bir yapay zeka uygulamasıdır.',
                                style: TextStyle(fontSize: 16 * scale),
                              ),
                              SizedBox(height: 30 * scale),
                              Text(
                                'Yakındaki Diş Hastaneleri',
                                style: TextStyle(
                                  fontSize: 20 * scale,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF00796B),
                                ),
                              ),
                              SizedBox(height: 10 * scale),
                              ElevatedButton.icon(
                                onPressed: () => _showMapDialog(context),
                                icon: Icon(Icons.map, size: 20 * scale),
                                label: Text("Haritada Gör", style: TextStyle(fontSize: 16 * scale)),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.teal,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12 * scale)),
                                ),
                              ),
                              SizedBox(height: 20 * scale),
                              Center(
                                child: Image.asset('resimlerim/disim.jpg', height: 180 * scale, width: 180 * scale),
                              ),
                              SizedBox(height: 20 * scale),
                              Center(
                                child: ElevatedButton(
                                  onPressed: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(builder: (context) => const LoginPage()),
                                    );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30 * scale)),
                                    padding: EdgeInsets.symmetric(horizontal: 40 * scale, vertical: 12 * scale),
                                  ),
                                  child: Text('Çıkış Yap', style: TextStyle(fontSize: 16 * scale, color: Colors.white)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12 * scale, vertical: 12 * scale),
                  child: Container(
                    height: 70 * scale,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20 * scale),
                      border: Border.all(color: Colors.grey.shade300),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8 * scale,
                          offset: Offset(0, -2 * scale),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        _buildBottomNavItem(context, Icons.search, "Tespit Et", 0, selectedIndex == 0, scale),
                        _buildBottomNavItem(context, Icons.home, "Anasayfa", 1, selectedIndex == 1, scale),
                        _buildBottomNavItem(context, Icons.person, "Profil", 2, selectedIndex == 2, scale),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildBottomNavItem(
    BuildContext context,
    IconData icon,
    String label,
    int index,
    bool selected,
    double scale,
  ) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (index == 0) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const AnaSayfa()));
          } else if (index == 1) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const IlkSayfam()));
          }
        },
        child: Container(
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF007C91) : const Color(0xFFF3F6F8),
            borderRadius: BorderRadius.only(
              topLeft: index == 0 ? Radius.circular(20 * scale) : Radius.zero,
              bottomLeft: index == 0 ? Radius.circular(20 * scale) : Radius.zero,
              topRight: index == 2 ? Radius.circular(20 * scale) : Radius.zero,
              bottomRight: index == 2 ? Radius.circular(20 * scale) : Radius.zero,
            ),
          ),
          padding: EdgeInsets.symmetric(vertical: 8 * scale),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: selected ? 26 * scale : 22 * scale, color: selected ? Colors.white : Colors.grey),
              SizedBox(height: 4 * scale),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11 * scale,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                  color: selected ? Colors.white : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
