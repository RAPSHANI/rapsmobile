import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../models/villa.dart';

class VillaDetailScreen extends StatefulWidget {
  final Villa villa;

  VillaDetailScreen({required this.villa});

  @override
  _VillaDetailScreenState createState() => _VillaDetailScreenState();
}

class _VillaDetailScreenState extends State<VillaDetailScreen> {
  final NumberFormat _currencyFormat = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  AudioPlayer? _audioPlayer;
  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  YoutubePlayerController? _youtubeController;
  bool _isAudioPlaying = false;
  int _currentImageIndex = 0;

  @override
  void initState() {
    super.initState();
    _initializeMedia();
  }

  void _initializeMedia() {
    // Initialize audio player
    if (widget.villa.audioUrl != null) {
      _audioPlayer = AudioPlayer();
    }

    // Initialize video player
    if (widget.villa.videoUrl != null) {
      _videoController = VideoPlayerController.network(widget.villa.videoUrl!)
        ..initialize().then((_) {
          setState(() {});
          _chewieController = ChewieController(
            videoPlayerController: _videoController!,
            autoPlay: false,
            looping: false,
            aspectRatio: _videoController!.value.aspectRatio,
          );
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
  }

  @override
  void dispose() {
    _audioPlayer?.dispose();
    _videoController?.dispose();
    _chewieController?.dispose();
    _youtubeController?.dispose();
    super.dispose();
  }

  Future<void> _toggleAudio() async {
    if (_audioPlayer == null || widget.villa.audioUrl == null) return;

    if (_isAudioPlaying) {
      await _audioPlayer!.pause();
    } else {
      await _audioPlayer!.play(UrlSource(widget.villa.audioUrl!));
    }
    setState(() {
      _isAudioPlaying = !_isAudioPlaying;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Villa'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Gallery
            _buildImageGallery(),
            
            // Main Content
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
                      color: Colors.black87,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '${_currencyFormat.format(widget.villa.price)}/malam',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  SizedBox(height: 16),

                  // Location and Capacity
                  Row(
                    children: [
                      Icon(Icons.location_on, size: 20, color: Colors.grey[600]),
                      SizedBox(width: 4),
                      Text(
                        widget.villa.location,
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                      SizedBox(width: 24),
                      Icon(Icons.people, size: 20, color: Colors.grey[600]),
                      SizedBox(width: 4),
                      Text(
                        '${widget.villa.capacity} orang',
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),

                  // Description
                  _buildSection(
                    'Deskripsi',
                    Text(
                      widget.villa.description,
                      style: TextStyle(fontSize: 15, height: 1.5),
                    ),
                  ),

                  // Facilities
                  if (widget.villa.facilities.isNotEmpty) ...[
                    SizedBox(height: 24),
                    _buildSection(
                      'Fasilitas',
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: widget.villa.facilities.map((facility) {
                          return Chip(
                            label: Text(facility),
                            backgroundColor: Colors.blue[50],
                            labelStyle: TextStyle(color: Color(0xFF1976D2)),
                          );
                        }).toList(),
                      ),
                    ),
                  ],

                  // Audio Player
                  if (widget.villa.audioUrl != null) ...[
                    SizedBox(height: 24),
                    _buildSection(
                      'Audio Deskripsi',
                      _buildAudioPlayer(),
                    ),
                  ],

                  // Video Player (from Firebase Storage)
                  if (widget.villa.videoUrl != null && _chewieController != null) ...[
                    SizedBox(height: 24),
                    _buildSection(
                      'Video Villa',
                      AspectRatio(
                        aspectRatio: _videoController!.value.aspectRatio,
                        child: Chewie(controller: _chewieController!),
                      ),
                    ),
                  ],

                  // YouTube Player
                  if (widget.villa.youtubeUrl != null && _youtubeController != null) ...[
                    SizedBox(height: 24),
                    _buildSection(
                      'Video YouTube',
                      YoutubePlayer(
                        controller: _youtubeController!,
                        showVideoProgressIndicator: true,
                      ),
                    ),
                  ],

                  // Owner Info
                  SizedBox(height: 24),
                  _buildSection(
                    'Informasi Pemilik',
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.person, size: 20, color: Colors.grey[600]),
                            SizedBox(width: 8),
                            Text(
                              widget.villa.ownerName,
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.phone, size: 20, color: Colors.grey[600]),
                            SizedBox(width: 8),
                            Text(
                              widget.villa.ownerPhone,
                              style: TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, -2),
            ),
          ],
        ),
        child: ElevatedButton(
          onPressed: () {
            // Implement booking functionality here
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Hubungi: ${widget.villa.ownerPhone}')),
            );
          },
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
              'Hubungi Pemilik',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 48),
          ),
        ),
      ),
    );
  }

  Widget _buildImageGallery() {
    if (widget.villa.photoUrls.isEmpty) {
      return Container(
        height: 300,
        color: Colors.grey[300],
        child: Center(
          child: Icon(Icons.villa, size: 80, color: Colors.grey),
        ),
      );
    }

    return Column(
      children: [
        // Main Image
        CachedNetworkImage(
          imageUrl: widget.villa.photoUrls[_currentImageIndex],
          height: 300,
          width: double.infinity,
          fit: BoxFit.cover,
          placeholder: (context, url) => Container(
            height: 300,
            color: Colors.grey[300],
            child: Center(child: CircularProgressIndicator()),
          ),
          errorWidget: (context, url, error) => Container(
            height: 300,
            color: Colors.grey[300],
            child: Icon(Icons.error, size: 50, color: Colors.grey),
          ),
        ),
        // Thumbnails
        if (widget.villa.photoUrls.length > 1)
          Container(
            height: 80,
            margin: EdgeInsets.symmetric(vertical: 8),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 8),
              itemCount: widget.villa.photoUrls.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _currentImageIndex = index;
                    });
                  },
                  child: Container(
                    width: 80,
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: _currentImageIndex == index
                            ? Color(0xFF1976D2)
                            : Colors.transparent,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: CachedNetworkImage(
                        imageUrl: widget.villa.photoUrls[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildAudioPlayer() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              _isAudioPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
              size: 48,
              color: Color(0xFF1976D2),
            ),
            onPressed: _toggleAudio,
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Deskripsi Audio',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _isAudioPlaying ? 'Sedang diputar...' : 'Tekan untuk memutar',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, Widget content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 12),
        content,
      ],
    );
  }
}
