import 'package:aidental/screens/anasayfa.dart';
import 'package:aidental/screens/profil.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

class IlkSayfam extends StatefulWidget {
  const IlkSayfam({super.key});

  @override
  State<IlkSayfam> createState() => _IlkSayfamState();
}

class _IlkSayfamState extends State<IlkSayfam> {
  int _selectedIndex = 1;
  late VideoPlayerController _controller;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('resimlerim/videoplayback.webm')
      ..initialize().then((_) {
        setState(() {});
        _controller.setLooping(true);
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _fastForward() {
    final currentPosition = _controller.value.position;
    final maxPosition = _controller.value.duration;
    Duration newPosition = currentPosition + const Duration(seconds: 5);
    if (newPosition > maxPosition) newPosition = maxPosition;
    _controller.seekTo(newPosition);
  }

  void _rewind() {
    final currentPosition = _controller.value.position;
    Duration newPosition = currentPosition - const Duration(seconds: 5);
    if (newPosition < Duration.zero) newPosition = Duration.zero;
    _controller.seekTo(newPosition);
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFF48D1CC),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.04, vertical: h * 0.01),
              child: Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(vertical: h * 0.01),
                padding: EdgeInsets.symmetric(vertical: h * 0.02),
                decoration: BoxDecoration(
                  color: const Color(0xFF00BFA5),
                  borderRadius: BorderRadius.circular(w * 0.08),
                  boxShadow: [BoxShadow(color: Colors.blue.shade300, blurRadius: 10, offset: const Offset(0, 6))],
                ),
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'DENTAI',
                        style: GoogleFonts.poppins(
                          fontSize: w * 0.07,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 2,
                        ),
                      ),
                      SizedBox(width: w * 0.03),
                      Image.asset('resimlerim/tooth_icon.png', height: w * 0.1, width: w * 0.1, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ),
            Text(
              'Diş sağlığınız artık cebinizde',
              style: GoogleFonts.poppins(fontSize: w * 0.045, fontWeight: FontWeight.w500, color: Colors.white70),
              textAlign: TextAlign.center,
            ),
            Padding(
              padding: EdgeInsets.all(w * 0.05),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(w * 0.05),
                  border: Border.all(color: Colors.white38),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      height: h * 0.50,
                      width: double.infinity,
                      child:
                          _controller.value.isInitialized
                              ? AspectRatio(aspectRatio: _controller.value.aspectRatio, child: VideoPlayer(_controller))
                              : Center(
                                child: Text(
                                  'Video Yükleniyor...',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: w * 0.04,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                    ),
                    Container(
                      height: h * 0.08,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(w * 0.05),
                          bottomRight: Radius.circular(w * 0.05),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          IconButton(
                            iconSize: w * 0.09,
                            color: Colors.black87,
                            onPressed: _rewind,
                            icon: const Icon(Icons.replay_5),
                          ),
                          SizedBox(width: w * 0.06),
                          IconButton(
                            iconSize: w * 0.12,
                            color: Colors.black87,
                            onPressed: () {
                              setState(() {
                                _controller.value.isPlaying ? _controller.pause() : _controller.play();
                              });
                            },
                            icon: Icon(
                              _controller.value.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                            ),
                          ),
                          SizedBox(width: w * 0.06),
                          IconButton(
                            iconSize: w * 0.09,
                            color: Colors.black87,
                            onPressed: _fastForward,
                            icon: const Icon(Icons.forward_5),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: w * 0.03, vertical: h * 0.01),
              child: Container(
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
                    Expanded(child: _buildNavItem(Icons.search, "Tespit Et", 0, w)),
                    Expanded(child: _buildNavItem(Icons.home, "Anasayfa", 1, w)),
                    Expanded(child: _buildNavItem(Icons.person, "Profil", 2, w)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index, double w) {
    bool selected = _selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
        if (index == 0) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AnaSayfa()));
        } else if (index == 2) {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const YeniFormSayfasi()));
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: selected ? const Color(0xFF007C91) : const Color(0xFFF3F6F8),
          borderRadius: BorderRadius.only(
            topLeft: index == 0 ? Radius.circular(w * 0.05) : Radius.zero,
            bottomLeft: index == 0 ? Radius.circular(w * 0.05) : Radius.zero,
            topRight: index == 2 ? Radius.circular(w * 0.05) : Radius.zero,
            bottomRight: index == 2 ? Radius.circular(w * 0.05) : Radius.zero,
          ),
        ),
        padding: EdgeInsets.symmetric(vertical: w * 0.015),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: selected ? w * 0.07 : w * 0.06, color: selected ? Colors.white : Colors.grey),
            SizedBox(height: w * 0.01),
            Text(
              label,
              style: TextStyle(
                fontSize: w * 0.03,
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                color: selected ? Colors.white : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
