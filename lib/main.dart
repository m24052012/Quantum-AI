// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use
import 'dart:async';
import 'dart:html' as html;
import 'dart:ui_web' as ui_web;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Maryam Portfolio',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  List<String> transcriptAssets = [];
  bool loading = true;
  late YoutubePlayerController _ytController;
  Timer? _midnightTimer;

  // Define sisters with their date of birth (kept in code for calculation)
  final List<Map<String, dynamic>> sisters = [
    {
      'name': 'Maryam Haque',
      'dob': DateTime(2012, 5, 24),
      'transcript': [
        'assets/transcripts/Final_MaryamHaque_7A_page1.jpg',
        'assets/transcripts/Final_MaryamHaque_7A_page2.jpg',
      ]
    },
    {
      'name': 'Maria Haque',
      'dob': DateTime(2013, 12, 31),
      'transcript': [
        'assets/transcripts/Final_MariaHaque_6D_page1.jpg',
        'assets/transcripts/Final_MariaHaque_6D_page2.jpg',
      ]
    },
    {
      'name': 'Faria Haque',
      'dob': DateTime(2015, 12, 8),
      'transcript': [
        'assets/transcripts/Final_FariaHaque_4B_page1.jpg',
        'assets/transcripts/Final_FariaHaque_4B_page2.jpg',
        'assets/transcripts/Final_FariaHaque_4B_page3.jpg',
      ]
    },
    {
      'name': 'Hadia Haque',
      'dob': DateTime(2018, 3, 20),
      'transcript': [
        'assets/transcripts/Final_HadiaHaque_2M_page1.jpg',
        'assets/transcripts/Final_HadiaHaque_2M_page2.jpg',
      ]
    },
  ];

  Widget _buildSisterCard(Map<String, dynamic> s) {
    final name = s['name'] as String;
    final transcript = s['transcript'];
    String gradeText = '';
    if (name == 'Maryam Haque') {
      gradeText = 'Currently in 8th Grade (Edexcel IGCSE)';
    } else if (name == 'Maria Haque') {
      gradeText = 'Currently in 7th Grade (Edexcel IGCSE)';
    } else if (name == 'Faria Haque') {
      gradeText = 'Currently in 5th Grade (Edexcel IGCSE)';
    } else if (name == 'Hadia Haque') {
      gradeText = 'Currently in 3rd Grade (Edexcel IGCSE)';
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const CircleAvatar(
          radius: 28,
          backgroundImage: AssetImage('assets/images/quantum_girl_profile.png'),
          backgroundColor: Colors.transparent,
        ),
        const SizedBox(height: 6),
        Text(
          name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.2,
            color: Colors.black,
            shadows: [Shadow(color: Colors.black12, blurRadius: 2)],
          ),
        ),
        const SizedBox(height: 6),
        Center(
          child: SizedBox(
            height: 64,
            width: 230,
            child: transcript != null
                ? DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(32),
                        onTap: () {
                          final List<String> images = transcript is List<String>
                              ? transcript.cast<String>()
                              : [transcript as String];
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => FullscreenGallery(images: images),
                            ),
                          );
                        },
                        child: Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                gradeText,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                  shadows: [Shadow(color: Colors.black26, blurRadius: 2)],
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                'View last year Transcript',
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  shadows: [Shadow(color: Colors.black38, blurRadius: 3)],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(32),
                    ),
                    child: Center(
                      child: Text(
                        'Transcript coming soon',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
          ),
        ),
      ],
    );
  }

  @override
  void initState() {
    super.initState();
    _ytController = YoutubePlayerController.fromVideoId(
      videoId: 'i5LLTJ-XnJ4',
      autoPlay: false,
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: true,
      ),
    );
    _scheduleDailyAgeUpdate();
  }

  @override
  void dispose() {
    _midnightTimer?.cancel();
    _ytController.close();
    super.dispose();
  }

  void _scheduleDailyAgeUpdate() {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day).add(const Duration(days: 1));
    final duration = tomorrow.difference(now);
    _midnightTimer = Timer(duration, () {
      setState(() {});
      _midnightTimer = Timer.periodic(const Duration(days: 1), (_) => setState(() {}));
    });
  }

  // Create a web iframe embed box (works only on web)
  Widget _buildEmbedBox(String src, double width) {
    if (!kIsWeb) {
      return Container(
        width: width,
        height: width * 9 / 16,
        color: Colors.black12,
        child: const Center(child: Text('Embed available on web only')),
      );
    }
    final viewId = 'embed-${src.hashCode}-${DateTime.now().millisecondsSinceEpoch}';
    // register view factory
    ui_web.platformViewRegistry.registerViewFactory(viewId, (int _ ) {
      final iframe = html.IFrameElement()
        ..width = '100%'
        ..height = '100%'
        ..src = src
        ..style.border = '0'
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.display = 'block'
        ..allow = 'accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture'
        ..allowFullscreen = true;
      return iframe;
    });
    return SizedBox(
      width: width,
      height: width * 9 / 16,
      child: HtmlElementView(viewType: viewId),
    );
  }

  Widget _buildLinkedInCard(String url) {
    const cardWidth = 320.0;
    return GestureDetector(
      onTap: () {
        if (kIsWeb) {
          html.window.open(url, '_blank');
        }
      },
      child: Container(
        width: cardWidth,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(6)),
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.link, color: Colors.white, size: 40),
            SizedBox(height: 8),
            Text('STEM/Robotics Showcase', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            SizedBox(height: 6),
            Text('Open on LinkedIn', style: TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  // Helper to render a titled embed (title above iframe)
  Widget _buildLabeledEmbed(String title, String src, double width) {
    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          _buildEmbedBox(src, width),
        ],
      ),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Q-A.I. --- Quantum - Artificial Intelligence')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Team avatars (start of page)
            const Text('We are Q-A.I. — Four sisters using Quantum logic and Artificial Intelligence to read the world and write a better future',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 14)),
            const SizedBox(height: 14),
            // Show sisters in a ROW on wide screens, column on small screens
            LayoutBuilder(builder: (context, constraints) {
              if (constraints.maxWidth > 700) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: sisters
                      .map<Widget>((s) => Flexible(
                            flex: 1,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _buildSisterCard(s),
                                ],
                              ),
                            ),
                          ))
                      .toList(),
                );
              }
              return Column(
                children: sisters.map<Widget>((s) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: _buildSisterCard(s),
                    )).toList(),
              );
            }),
            const SizedBox(height: 18),
            const SizedBox(height: 8),
            LayoutBuilder(builder: (context, constraints) {
              const spacing = 12.0;
              int columns;
              if (constraints.maxWidth > 1100) {
                columns = 4;
              } else if (constraints.maxWidth > 800) {
                columns = 3;
              } else if (constraints.maxWidth > 500) {
                columns = 2;
              } else {
                columns = 1;
              }
              final itemWidth = (constraints.maxWidth - spacing * (columns - 1)) / columns;
              return Wrap(
                spacing: spacing,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  _buildLabeledEmbed('AI Portfolio (AIDA App)', 'https://www.youtube.com/embed/i5LLTJ-XnJ4?si=xhpyUUkMMr-v-lBV', itemWidth),
                  _buildLabeledEmbed('IoT / Cloud', 'https://www.youtube.com/embed/videoseries?list=PLXMOIbQfRO9eJd-GlgQgAqPONu6kuKyv8', itemWidth),
                  _buildLabeledEmbed('Creative Animation / Podcast Talent', 'https://www.youtube.com/embed/SElemGsJzrU?si=t_wqvdFxo_5T_bQX', itemWidth),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('STEM / Robotics Showcase', style: TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      _buildLinkedInCard('https://www.linkedin.com/posts/adnan-ul-haque-ab94b2157_teamericssonmea-buildwithgemini-activity-6899586591661056000-yT5k'),
                    ],
                  ),
                ],
              );
            }),
            if (loading) const Padding(padding: EdgeInsets.only(top: 12), child: CircularProgressIndicator()),
          ],
        ),
      ),
    );
  }
}

// --- Top-level widget classes ---

class TranscriptsPage extends StatelessWidget {
  final List<String> transcriptAssets;
  const TranscriptsPage({super.key, required this.transcriptAssets});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Transcripts')),
      body: transcriptAssets.isEmpty
          ? const Center(child: Text('No transcripts found. Add JPEGs/PNGs to assets/transcripts.'))
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: transcriptAssets.length,
              itemBuilder: (context, index) {
                final path = transcriptAssets[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => FullscreenImage(path: path)),
                  ),
                  child: Card(child: Image.asset(path, fit: BoxFit.cover)),
                );
              },
            ),
    );
  }
}

class FullscreenImage extends StatelessWidget {
  final String path;
  const FullscreenImage({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(child: InteractiveViewer(child: Image.asset(path))),
    );
  }
}

class FullscreenGallery extends StatefulWidget {
  final List<String> images;
  const FullscreenGallery({super.key, required this.images});

  @override
  State<FullscreenGallery> createState() => _FullscreenGalleryState();
}

class _FullscreenGalleryState extends State<FullscreenGallery> {
  late PageController _controller;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goToPage(int page) {
    if (page >= 0 && page < widget.images.length) {
      _controller.animateToPage(
        page,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
      setState(() => _currentPage = page);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        alignment: Alignment.center,
        children: [
          PageView.builder(
            controller: _controller,
            itemCount: widget.images.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (context, index) {
              return Center(
                child: Image.asset(widget.images[index], fit: BoxFit.contain),
              );
            },
          ),
          if (_currentPage > 0)
            Positioned(
              left: 16,
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios),
                iconSize: 36,
                onPressed: () => _goToPage(_currentPage - 1),
              ),
            ),
          if (_currentPage < widget.images.length - 1)
            Positioned(
              right: 16,
              child: IconButton(
                icon: const Icon(Icons.arrow_forward_ios),
                iconSize: 36,
                onPressed: () => _goToPage(_currentPage + 1),
              ),
            ),
        ],
      ),
    );
  }
}
