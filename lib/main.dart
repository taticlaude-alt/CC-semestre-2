import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.deepPurple[900],
        primaryColor: Colors.purpleAccent,
      ),
      home: const MusicHomePage(),
    );
  }
}

class MusicHomePage extends StatelessWidget {
  const MusicHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[900],
        elevation: 0,
        title: const Text(
          'VISUAL HARMONY',
          style: TextStyle(
            color: Colors.purpleAccent,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        actions: const [
          IconButton(
            icon: Icon(Icons.search, color: Colors.white),
            onPressed: null,
          ),
          CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(
              'https://images.unsplash.com/photo-1549205983-68e3cf4debd1?crop=entropy&cs=tinysrgb&fit=crop&h=150&w=150&q=80',
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Featured New Releases"),
            _buildFeaturedList(),
            const SizedBox(height: 24),
            _buildSectionTitle("Continue Listening"),
            _buildContinueListening(context),
            const SizedBox(height: 32),
            _buildSectionTitle("Your Playlists"),
            _buildPlaylistHorizontal(),
            const SizedBox(height: 100),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.deepPurple[900],
        selectedItemColor: Colors.purpleAccent,
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.library_music), label: 'Library'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.purpleAccent,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildFeaturedList() {
    final covers = [
      'https://picsum.photos/seed/purple1/300/300',
      'https://picsum.photos/seed/purple2/300/300',
      'https://picsum.photos/seed/purple3/300/300',
      'https://picsum.photos/seed/purple4/300/300',
      'https://picsum.photos/seed/purple5/300/300',
    ];

    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemCount: covers.length,
        itemBuilder: (context, index) {
          return Container(
            width: 160,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.5),
                  blurRadius: 10,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                covers[index],
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey[850],
                  child: const Icon(Icons.music_note, size: 60, color: Colors.purpleAccent),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContinueListening(BuildContext context) {
    final songs = [
      {'title': 'Sunny Days', 'artist': 'Alexia', 'img': 'https://picsum.photos/seed/purple6/800/800', 'audio': 'black-madame-claude.mp3'},
      {'title': 'After Hours', 'artist': 'The Weeknd', 'img': 'https://picsum.photos/seed/purple7/800/800', 'audio': 'black-madame-claude.mp3'},
      {'title': 'Neon Dreams', 'artist': 'Dua Lipa', 'img': 'https://picsum.photos/seed/purple8/800/800', 'audio': 'paris-paloma-labour.mp3'},
      {'title': 'Moonlight Drive', 'artist': 'The Lumineers', 'img': 'https://picsum.photos/seed/purple9/800/800', 'audio': 'paris-paloma-labour.mp3'},
      {'title': 'Groove Theory', 'artist': 'J. Cole', 'img': 'https://picsum.photos/seed/purple10/800/800', 'audio': 'paris-paloma-labour.mp3'},
    ];

    return Column(
      children: List.generate(songs.length, (index) {
        final song = songs[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  song['img']!,
                  width: 70,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      song['title']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      song['artist']!,
                      style: const TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.play_circle_fill, color: Colors.purpleAccent, size: 36),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MusicPlayerPage(
                        title: song['title']!,
                        artist: song['artist']!,
                        imageUrl: song['img']!,
                        audioUrl: song['audio']!,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildPlaylistHorizontal() {
    final playlists = [
      {'title': 'Morning Motivation', 'count': '18', 'img': 'https://picsum.photos/seed/purple11/400/400'},
      {'title': 'Chill Beats', 'count': '42', 'img': 'https://picsum.photos/seed/purple12/400/400'},
      {'title': 'Workout Mix', 'count': '25', 'img': 'https://picsum.photos/seed/purple13/400/400'},
      {'title': 'Neon Nights', 'count': '31', 'img': 'https://picsum.photos/seed/purple14/400/400'},
      {'title': 'Top Hits 2026', 'count': '50', 'img': 'https://picsum.photos/seed/purple15/400/400'},
    ];

    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: playlists.length,
        itemBuilder: (context, index) {
          final pl = playlists[index];
          return Container(
            width: 160,
            margin: const EdgeInsets.only(right: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    pl['img']!,
                    height: 140,
                    width: 160,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  pl['title']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  '${pl['count']} songs',
                  style: const TextStyle(color: Colors.grey, fontSize: 13),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ───────────────────────────────────────────────
//                  PLAYER SCREEN
// ───────────────────────────────────────────────

class MusicPlayerPage extends StatefulWidget {
  final String title;
  final String artist;
  final String imageUrl;
  final String audioUrl;

  const MusicPlayerPage({
    super.key,
    required this.title,
    required this.artist,
    required this.imageUrl,
    required this.audioUrl,
  });

  @override
  State<MusicPlayerPage> createState() => _MusicPlayerPageState();
}

class _MusicPlayerPageState extends State<MusicPlayerPage> {
  final AudioPlayer _player = AudioPlayer();
  bool isPlaying = false;
  Duration duration = Duration.zero;
  Duration position = Duration.zero;

  @override
  void initState() {
    super.initState();
    _player.setSource(UrlSource("assets/audio/${widget.audioUrl}"));

    _player.onPlayerStateChanged.listen((state) {
      setState(() {
        isPlaying = state == PlayerState.playing;
      });
    });

    _player.onDurationChanged.listen((newDuration) {
      setState(() {
        duration = newDuration;
      });
    });

    _player.onPositionChanged.listen((newPosition) {
      setState(() {
        position = newPosition;
      });
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  String formatTime(Duration d) {
    return d.toString().split('.').first.substring(2, 7);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[900],
      appBar: AppBar(
        backgroundColor: Colors.deepPurple[900],
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.purpleAccent),
          onPressed: () {
            _player.stop();
            Navigator.pop(context);
          },
        ),
        title: Text(
          widget.title,
          style: const TextStyle(color: Colors.purpleAccent),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 20),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  widget.imageUrl,
                  height: 320,
                  width: 320,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),
              Text(widget.title,
                  style: const TextStyle(
                      color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(widget.artist,
                  style: const TextStyle(color: Colors.grey, fontSize: 18)),
              const SizedBox(height: 30),
              Slider(
                min: 0,
                max: duration.inSeconds.toDouble(),
                value: position.inSeconds.toDouble().clamp(0, duration.inSeconds.toDouble()),
                onChanged: (value) async {
                  final pos = Duration(seconds: value.toInt());
                  await _player.seek(pos);
                },
                activeColor: Colors.purpleAccent,
                inactiveColor: Colors.grey[800],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(formatTime(position), style: const TextStyle(color: Colors.grey)),
                    Text(formatTime(duration), style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.skip_previous, color: Colors.white, size: 40),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(
                        isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                        color: Colors.purpleAccent,
                        size: 80),
                    onPressed: () {
                      if (isPlaying) {
                        _player.pause();
                      } else {
                        _player.resume();
                      }
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.skip_next, color: Colors.white, size: 40),
                    onPressed: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}