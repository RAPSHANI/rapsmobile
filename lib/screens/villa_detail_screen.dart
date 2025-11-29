import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:video_player/video_player.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:intl/intl.dart';
import '../models/villa.dart';

class VillaDetailScreen extends StatefulWidget {
  final Villa villa;

  const VillaDetailScreen({Key? key, required this.villa}) : super(key: key);

  @override
  _VillaDetailScreenState createState() => _VillaDetailScreenState();
}

class _VillaDetailScreenState extends State<VillaDetailScreen> {
  VideoPlayerController? _videoController;
  YoutubePlayerController? _youtubeController;
  AudioPlayer? _audioPlayer;
  bool _isPlayingAudio = false;
  int _currentPhotoIndex = 0;

  final NumberFormat currencyFormat = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  @override
  void initState() {
    super.initState();
    _initializeMedia();
  }

  void _initializeMedia() {
    // Initialize video player
    if (widget.villa.videoUrl != null) {
      _videoController = VideoPlayerController.network(widget.villa.videoUrl!)
        ..initialize().then((_) {
          setState(() {});
        });
    }

    // Initialize YouTube player
    if (widget.villa.youtubeUrl != null) {
      String? videoId = YoutubePlayer.convertUrlToId(widget.villa.youtubeUrl!);
      if (videoId != null) {
        _youtubeController = YoutubePlayerController(
          initialVideoId: videoId,
          flags: YoutubePlayerFlags(
            autoPlay: false,
            mute: false,
          ),
        );
      }
    }

    // Initialize audio player
    if (widget.villa.audioUrl != null) {
      _audioPlayer = AudioPlayer();
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _youtubeController?.dispose();
    _audioPlayer?.dispose();
    super.dispose();
  }

  void _toggleAudio() async {
    if (_audioPlayer == null || widget.villa.audioUrl == null) return;

    if (_isPlayingAudio) {
      await _audioPlayer!.pause();
      setState(() {
        _isPlayingAudio = false;
      });
    } else {
      await _audioPlayer!.play(widget.villa.audioUrl!);
      setState(() {
        _isPlayingAudio = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.villa.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Photo Gallery
            _buildPhotoGallery(),

            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name and Price
                  Text(
                    widget.villa.name,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${currencyFormat.format(widget.villa.price)} / malam',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Description
                  Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    widget.villa.description,
                    style: TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 20),

                  // Audio Description
                  if (widget.villa.audioUrl != null) ...[
                    Text(
                      'Audio Deskripsi',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    _buildAudioPlayer(),
                    SizedBox(height: 20),
                  ],

                  // Video from Storage
                  if (widget.villa.videoUrl != null) ...[
                    Text(
                      'Video Villa',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    _buildVideoPlayer(),
                    SizedBox(height: 20),
                  ],

                  // YouTube Video
                  if (widget.villa.youtubeUrl != null) ...[
                    Text(
                      'Video YouTube',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    _buildYouTubePlayer(),
                    SizedBox(height: 20),
                  ],

                  // Contact Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // Show contact dialog or WhatsApp integration
                        _showContactDialog();
                      },
                      icon: Icon(Icons.phone),
                      label: Text('Hubungi Pemilik'),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoGallery() {
    if (widget.villa.photoUrls.isEmpty) {
      return Container(
        height: 250,
        color: Colors.grey[300],
        child: Icon(Icons.villa, size: 100, color: Colors.grey[600]),
      );
    }

    return Column(
      children: [
        Container(
          height: 250,
          child: PageView.builder(
            itemCount: widget.villa.photoUrls.length,
            onPageChanged: (index) {
              setState(() {
                _currentPhotoIndex = index;
              });
            },
            itemBuilder: (context, index) {
              return CachedNetworkImage(
                imageUrl: widget.villa.photoUrls[index],
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: Colors.grey[300],
                  child: Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Container(
                  color: Colors.grey[300],
                  child: Icon(Icons.error, size: 50, color: Colors.red),
                ),
              );
            },
          ),
        ),
        if (widget.villa.photoUrls.length > 1)
          Container(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.villa.photoUrls.length,
                (index) => Container(
                  margin: EdgeInsets.symmetric(horizontal: 4),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _currentPhotoIndex == index
                        ? Theme.of(context).primaryColor
                        : Colors.grey[300],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildAudioPlayer() {
    return Card(
      child: ListTile(
        leading: Icon(Icons.audiotrack, color: Theme.of(context).primaryColor),
        title: Text('Audio Deskripsi Villa'),
        trailing: IconButton(
          icon: Icon(_isPlayingAudio ? Icons.pause_circle : Icons.play_circle),
          iconSize: 48,
          color: Theme.of(context).primaryColor,
          onPressed: _toggleAudio,
        ),
      ),
    );
  }

  Widget _buildVideoPlayer() {
    if (_videoController == null || !_videoController!.value.isInitialized) {
      return Container(
        height: 200,
        color: Colors.black,
        child: Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      );
    }

    return Column(
      children: [
        AspectRatio(
          aspectRatio: _videoController!.value.aspectRatio,
          child: VideoPlayer(_videoController!),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              icon: Icon(
                _videoController!.value.isPlaying ? Icons.pause : Icons.play_arrow,
              ),
              onPressed: () {
                setState(() {
                  if (_videoController!.value.isPlaying) {
                    _videoController!.pause();
                  } else {
                    _videoController!.play();
                  }
                });
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildYouTubePlayer() {
    if (_youtubeController == null) {
      return Container(
        height: 200,
        color: Colors.black,
        child: Center(
          child: Text(
            'Invalid YouTube URL',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    return YoutubePlayer(
      controller: _youtubeController!,
      showVideoProgressIndicator: true,
    );
  }

  void _showContactDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Hubungi Pemilik'),
        content: Text(
          'Fitur hubungi pemilik akan segera tersedia.\n\n'
          'Anda dapat mengintegrasikan WhatsApp atau nomor telepon di sini.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }
}
