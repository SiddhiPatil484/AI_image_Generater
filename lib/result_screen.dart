import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:flutter/rendering.dart';

class ResultScreen extends StatefulWidget {
  final String business;
  final String location;
  final String product;

  const ResultScreen({
    super.key,
    required this.business,
    required this.location,
    required this.product,
  });

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  final GlobalKey _bannerKey = GlobalKey();

  String buildPrompt() {
    return """
premium professional advertisement banner,
product hero shot: ${widget.product},
studio photography,
cinematic lighting with soft highlights,
high contrast,
shallow depth of field,
clean modern background with subtle gradient,
realistic shadows and reflections,
ultra realistic,
no text, no logos, no watermark
""";
  }

  Future<void> shareBanner() async {
    final file = await captureBanner();
    if (file == null) return;

    await Share.shareXFiles(
      [XFile(file.path)],
      text: 'Check out this advertisement!',
    );
  }

  Future<File?> captureBanner() async {
    try {
      RenderRepaintBoundary boundary =
          _bannerKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

      final ui.Image image = await boundary.toImage(pixelRatio: 3);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final pngBytes = byteData!.buffer.asUint8List();

      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/banner.png');
      await file.writeAsBytes(pngBytes);

      return file;
    } catch (e) {
      debugPrint("Capture error: $e");
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl =
        "https://image.pollinations.ai/prompt/${Uri.encodeComponent(buildPrompt())}";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Ad"),
        centerTitle: true,
        elevation: 0,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              RepaintBoundary(
                key: _bannerKey,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Stack(
                      children: [
                       AspectRatio(
                        aspectRatio: 4 / 5, 
                        child: Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                        ),
                        ),


                        // Subtle overlay
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Colors.black.withOpacity(0.15),
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.2),
                                ],
                              ),
                            ),
                          ),
                        ),
                       
                       
                        Positioned(
                          bottom: 20,
                          left: 20,
                          right: 20,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                               Text(
                              widget.business,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1.2,
                                shadows: [
                                Shadow(
                                  blurRadius: 10,
                                  color: Colors.black,
                                  offset: Offset(0, 2),
                                     ),
          ],
        ),
      ),
      const SizedBox(height: 6),
      Text(
        widget.location,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.white70,
          letterSpacing: 1.0,
          shadows: [
            Shadow(
              blurRadius: 6,
              color: Colors.black,
              offset: Offset(0, 1),
            ),
          ],
        ),
      ),
    ],
  ),
),

                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: GestureDetector(
          onTap: () => shareBanner(),
          child: Container(
            height: 56,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: const LinearGradient(
                colors: [
                  Color.fromARGB(255, 92, 35, 166),
                  Color.fromARGB(255, 24, 57, 205),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color.fromARGB(255, 30, 33, 178).withOpacity(0.4),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            alignment: Alignment.center,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.share, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  "Share",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
