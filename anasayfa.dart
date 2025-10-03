import 'dart:convert'; // base64 decode için
import 'dart:io';
import 'dart:typed_data';

import 'package:aidental/screens/ilksayfa.dart';
import 'package:aidental/screens/profil.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

class AnaSayfa extends StatefulWidget {
  const AnaSayfa({super.key});

  @override
  State<AnaSayfa> createState() => _AnaSayfaState();
}

class _AnaSayfaState extends State<AnaSayfa> {
  File? _selectedImage;
  Uint8List? _detectedImageBytes;
  bool _isLoading = false;

  List<dynamic> _detections = [];

  int _selectedIndex = 0;

  final Map<String, String> _labelTranslations = {
    'cavity': 'cavity (Çürük)',
    'fillings': 'fillings (Dolgu)',
    'impacted tooth': 'impacted tooth (Gömülü Diş)',
  };

  Future<void> _pickImage() async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
        _detectedImageBytes = null;
        _detections = [];
        _isLoading = true;
      });
      await _sendImageToApi();
    }
  }

  Future<void> _sendImageToApi() async {
    if (_selectedImage == null) return;

    try {
      var request = http.MultipartRequest('POST', Uri.parse('http://10.61.14.76:5000/detect'));
      //var request = http.MultipartRequest('POST', Uri.parse('http://172.20.10.6:5000/detect'));
      request.files.add(await http.MultipartFile.fromPath('image', _selectedImage!.path));
      var response = await request.send();

      var responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(responseBody);

        if (jsonResponse['image'] != null) {
          String base64Image = jsonResponse['image'];
          Uint8List bytes = base64Decode(base64Image);

          setState(() {
            _detectedImageBytes = bytes;
            _detections = jsonResponse['detections'] ?? [];
          });
        } else {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('API’den resim verisi gelmedi.')));
        }
      } else {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Sunucudan hata: ${response.statusCode} - $responseBody')));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('API isteği hatası: $e')));
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _onNavItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });

    if (index == 1) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const IlkSayfam()));
    } else if (index == 2) {
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const YeniFormSayfasi()));
    }
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF48D1CC),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: w * 0.05, vertical: h * 0.03),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: EdgeInsets.all(w * 0.06),
                decoration: BoxDecoration(
                  color: const Color(0xFF00BFA5),
                  borderRadius: BorderRadius.circular(w * 0.08),
                  boxShadow: [BoxShadow(color: Colors.blue.shade300, blurRadius: 10)],
                ),
                child: Center(
                  child: Text(
                    'Röntgen Seçimi',
                    style: TextStyle(fontSize: w * 0.07, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              SizedBox(height: h * 0.03),
              ElevatedButton(
                onPressed: _pickImage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(w * 0.04)),
                  padding: EdgeInsets.symmetric(horizontal: w * 0.1, vertical: h * 0.015),
                ),
                child: Text('Galeriden Seç', style: TextStyle(fontSize: w * 0.045)),
              ),
              SizedBox(height: h * 0.03),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(w * 0.05),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(w * 0.06),
                    boxShadow: [BoxShadow(color: Colors.teal.shade200, blurRadius: 10, offset: const Offset(0, 5))],
                  ),
                  child:
                      _isLoading
                          ? const Center(child: LinearProgressIndicator())
                          : _detectedImageBytes != null
                          ? Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(w * 0.04),
                                child: AspectRatio(
                                  aspectRatio: 4 / 3,
                                  child: Image.memory(_detectedImageBytes!, fit: BoxFit.cover),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Expanded(
                                child:
                                    _detections.isNotEmpty
                                        ? ListView.builder(
                                          itemCount: _detections.length,
                                          itemBuilder: (context, index) {
                                            final det = _detections[index];
                                            final translatedLabel = _labelTranslations[det['label']] ?? det['label'];
                                            return ListTile(
                                              leading: CircleAvatar(child: Text(det['id'].toString())),
                                              title: Text(translatedLabel),
                                              subtitle: Text('Güven: ${(det['score'] * 100).toStringAsFixed(1)}%'),
                                            );
                                          },
                                        )
                                        : const Center(child: Text('Tespit bulunamadı.')),
                              ),
                            ],
                          )
                          : _selectedImage != null
                          ? ClipRRect(
                            borderRadius: BorderRadius.circular(w * 0.04),
                            child: AspectRatio(
                              aspectRatio: 4 / 3,
                              child: Image.file(_selectedImage!, fit: BoxFit.cover),
                            ),
                          )
                          : const Center(
                            child: Text(
                              'Henüz bir röntgen seçilmedi.',
                              style: TextStyle(fontSize: 16, color: Colors.black54),
                            ),
                          ),
                ),
              ),
              SizedBox(height: h * 0.02),
              Container(
                height: h * 0.09,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(w * 0.05),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, -2)),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(child: _buildNavItem(Icons.search, 0, 'Tespit Et')),
                    Expanded(child: _buildNavItem(Icons.home, 1, 'Anasayfa')),
                    Expanded(child: _buildNavItem(Icons.person, 2, 'Profil')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index, String label) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => _onNavItemTapped(index),
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? Colors.teal : Colors.white,
          borderRadius: BorderRadius.zero, // tam köşe, köşe radius kaldırıldı
        ),
        padding: const EdgeInsets.symmetric(vertical: 8), // sadece yukarı-aşağı padding
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? Colors.white : Colors.teal),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.teal)),
          ],
        ),
      ),
    );
  }
}
