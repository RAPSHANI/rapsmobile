import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import '../models/villa.dart';
import '../services/villa_repository.dart';

class VillaDetailPage extends StatefulWidget {
  const VillaDetailPage({
    super.key,
    required this.villaId,
    this.initialVilla,
  });

  final String villaId;
  final Villa? initialVilla;

  @override
  State<VillaDetailPage> createState() => _VillaDetailPageState();
}

class _VillaDetailPageState extends State<VillaDetailPage> {
  final _priceFormatter = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp',
    decimalDigits: 0,
  );

  final _audioPlayer = AudioPlayer();
  StreamSubscription<PlayerState>? _playerStateSubscription;
  bool _isAudioLoading = false;
  bool _isAudioPlaying = false;
  String? _currentAudioUrl;

  VideoPlayerController? _videoController;
  Future<void>? _videoFuture;
  String? _currentVideoUrl;

  YoutubePlayerController? _youtubeController;
  String? _currentYoutubeId;

  int _galleryIndex = 0;

  @override
  void initState() {
    super.initState();
    _playerStateSubscription =
        _audioPlayer.playerStateStream.listen((playerState) {
      final playing = playerState.playing &&
          playerState.processingState != ProcessingState.completed;
      if (mounted) {
        setState(() {
          _isAudioPlaying = playing;
          _isAudioLoading =
              playerState.processingState == ProcessingState.loading ||
                  playerState.processingState == ProcessingState.buffering;
        });
      }
      if (playerState.processingState == ProcessingState.completed) {
        _audioPlayer.stop();
      }
    });
  }

  @override
  void dispose() {
    _playerStateSubscription?.cancel();
    _audioPlayer.dispose();
    _videoController?.dispose();
    _youtubeController?.dispose();
    super.dispose();
  }

  Future<void> _toggleAudio(String url) async {
    if (_isAudioPlaying && _currentAudioUrl == url) {
      await _audioPlayer.pause();
      return;
    }

    setState(() {
      _isAudioLoading = true;
      _currentAudioUrl = url;
    });

    try {
      await _audioPlayer.setUrl(url);
      await _audioPlayer.play();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal memutar audio: $error')),
        );
      }
    }
  }

  void _prepareVideo(String? videoUrl) {
    if (videoUrl == null || videoUrl.isEmpty) {
      _videoController?.dispose();
      _videoController = null;
      _videoFuture = null;
      _currentVideoUrl = null;
      return;
    }

    if (_currentVideoUrl == videoUrl) {
      return;
    }

    _videoController?.dispose();
    final controller = VideoPlayerController.network(videoUrl);
    setState(() {
      _videoController = controller;
      _currentVideoUrl = videoUrl;
      _videoFuture = controller.initialize();
    });
  }

  void _prepareYoutube(String? youtubeId) {
    if (youtubeId == null || youtubeId.isEmpty) {
      _youtubeController?.dispose();
      _youtubeController = null;
      _currentYoutubeId = null;
      return;
    }

    if (_currentYoutubeId == youtubeId) return;

    _youtubeController?.dispose();
    _youtubeController = YoutubePlayerController(
      initialVideoId: youtubeId,
      flags: const YoutubePlayerFlags(autoPlay: false),
    );
    _currentYoutubeId = youtubeId;
  }

  @override
  Widget build(BuildContext context) {
    final repository = context.read<VillaRepository>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Villa'),
      ),
      body: StreamBuilder<Villa?>(
        stream: repository.streamVillaById(widget.villaId),
        builder: (context, snapshot) {
          Villa? villa = snapshot.data ?? widget.initialVilla;

          if (snapshot.connectionState == ConnectionState.waiting && villa == null) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Tidak dapat memuat data: ${snapshot.error}'),
            );
          }

          if (villa == null) {
            return const Center(child: Text('Villa tidak ditemukan.'));
          }

          final detailVilla = villa;

          _prepareVideo(detailVilla.videoUrl);
          _prepareYoutube(detailVilla.youtubeVideoId);

          final gallery = detailVilla.galleryUrls.isNotEmpty
              ? detailVilla.galleryUrls
              : [detailVilla.thumbnailUrl];

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  height: 280,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      PageView.builder(
                        itemCount: gallery.length,
                        onPageChanged: (value) => setState(() => _galleryIndex = value),
                        itemBuilder: (context, index) {
                          final url = gallery[index];
                          return Hero(
                            tag: 'villa-${detailVilla.id}',
                            child: CachedNetworkImage(
                              imageUrl: url,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              placeholder: (context, url) => const Center(
                                child: CircularProgressIndicator(),
                              ),
                              errorWidget: (context, url, error) => Container(
                                color: Colors.grey.shade200,
                                child: const Icon(Icons.image_not_supported_outlined, size: 48),
                              ),
                            ),
                          );
                        },
                      ),
                      Positioned(
                        bottom: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Text(
                            '${_galleryIndex + 1}/${gallery.length}',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        detailVilla.name,
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _priceFormatter.format(detailVilla.pricePerNight) + ' / malam',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: Colors.deepOrange),
                      ),
                      if (detailVilla.location != null && detailVilla.location!.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.location_on_outlined, size: 18),
                            const SizedBox(width: 4),
                            Expanded(child: Text(detailVilla.location!)),
                          ],
                        ),
                      ],
                      const SizedBox(height: 16),
                      Text(detailVilla.description),
                      const SizedBox(height: 16),
                      if (detailVilla.highlights.isNotEmpty)
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: detailVilla.highlights
                              .map((highlight) => Chip(
                                    label: Text(highlight),
                                    backgroundColor:
                                        Theme.of(context).colorScheme.secondaryContainer,
                                  ))
                              .toList(),
                        ),
                      const SizedBox(height: 24),
                      _buildSectionTitle('Fasilitas'),
                      const SizedBox(height: 8),
                      if (detailVilla.facilities.isEmpty)
                        const Text('Data fasilitas belum tersedia.')
                      else
                        Column(
                          children: detailVilla.facilities
                              .map(
                                (facility) => ListTile(
                                  contentPadding: EdgeInsets.zero,
                                  leading: const Icon(Icons.check_circle_outline),
                                  title: Text(facility),
                                ),
                              )
                              .toList(),
                        ),
                      const SizedBox(height: 24),
                      if (detailVilla.audioUrl != null)
                        _buildAudioPlayer(context, detailVilla.audioUrl!),
                      if (detailVilla.videoUrl != null) ...[
                        const SizedBox(height: 24),
                        _buildVideoPlayer(),
                      ],
                      if (detailVilla.youtubeVideoId != null) ...[
                        const SizedBox(height: 24),
                        _buildYoutubePlayer(),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
    );
  }

  Widget _buildAudioPlayer(BuildContext context, String url) {
    return Card(
      child: ListTile(
        leading: _isAudioLoading
            ? const SizedBox(
                width: 32,
                height: 32,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : IconButton(
                icon: Icon(_isAudioPlaying ? Icons.pause_circle : Icons.play_circle),
                iconSize: 32,
                onPressed: () => _toggleAudio(url),
              ),
        title: const Text('Deskripsi Audio'),
        subtitle: const Text('Dengar narasi lengkap dari pengelola villa'),
      ),
    );
  }

  Widget _buildVideoPlayer() {
    final controller = _videoController;
    if (controller == null) {
      return const SizedBox.shrink();
    }

    return FutureBuilder<void>(
      future: _videoFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: CircularProgressIndicator());
        }

        return AspectRatio(
          aspectRatio: controller.value.aspectRatio,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              VideoPlayer(controller),
              _VideoControls(controller: controller),
            ],
          ),
        );
      },
    );
  }

  Widget _buildYoutubePlayer() {
    final controller = _youtubeController;
    if (controller == null) return const SizedBox.shrink();

    return YoutubePlayer(
      controller: controller,
      progressIndicatorColor: Colors.deepOrange,
      showVideoProgressIndicator: true,
    );
  }
}

class _VideoControls extends StatefulWidget {
  const _VideoControls({required this.controller});

  final VideoPlayerController controller;

  @override
  State<_VideoControls> createState() => _VideoControlsState();
}

class _VideoControlsState extends State<_VideoControls> {
  bool _isPlaying = false;
  late VoidCallback _listener;

  @override
  void initState() {
    super.initState();
    _listener = () {
      if (mounted) {
        setState(() {
          _isPlaying = widget.controller.value.isPlaying;
        });
      }
    };
    widget.controller.addListener(_listener);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: IconButton(
        iconSize: 48,
        color: Colors.white,
        icon: Icon(_isPlaying ? Icons.pause_circle : Icons.play_circle),
        onPressed: () {
          setState(() {
            if (widget.controller.value.isPlaying) {
              widget.controller.pause();
            } else {
              widget.controller.play();
            }
          });
        },
      ),
    );
  }
}
