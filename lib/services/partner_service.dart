import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class PartnerService {
  PartnerService({FirebaseFirestore? firestore, FirebaseStorage? storage})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _storage = storage ?? FirebaseStorage.instance;

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;
  final Uuid _uuid = const Uuid();

  Future<void> createVillaListing({
    required String name,
    required double pricePerNight,
    required String description,
    required File coverImage,
    List<File>? galleryImages,
    File? audioFile,
    File? videoFile,
    String? youtubeUrl,
    String? location,
    List<String>? facilities,
    List<String>? highlights,
  }) async {
    final docId = _uuid.v4();
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    final coverUrl = await _uploadAndGetUrl(
      coverImage,
      'villas/$docId/cover_$timestamp.jpg',
      contentType: 'image/jpeg',
    );

    final galleryUrls = <String>[];
    if (galleryImages != null) {
      for (var i = 0; i < galleryImages.length; i++) {
        final file = galleryImages[i];
        final url = await _uploadAndGetUrl(
          file,
          'villas/$docId/gallery_${timestamp}_$i.jpg',
          contentType: 'image/jpeg',
        );
        galleryUrls.add(url);
      }
    }

    String? audioUrl;
    if (audioFile != null) {
      audioUrl = await _uploadAndGetUrl(
        audioFile,
        'villas/$docId/audio_$timestamp.mp3',
        contentType: 'audio/mpeg',
      );
    }

    String? videoUrl;
    if (videoFile != null) {
      videoUrl = await _uploadAndGetUrl(
        videoFile,
        'villas/$docId/video_$timestamp.mp4',
        contentType: 'video/mp4',
      );
    }

    final youtubeVideoId = _extractYoutubeId(youtubeUrl);

    await _firestore.collection('villas').doc(docId).set({
      'name': name,
      'pricePerNight': pricePerNight,
      'description': description,
      'thumbnailUrl': coverUrl,
      'galleryUrls': galleryUrls,
      'audioUrl': audioUrl,
      'videoUrl': videoUrl,
      'youtubeVideoId': youtubeVideoId,
      'location': location,
      'facilities': facilities ?? <String>[],
      'highlights': highlights ?? <String>[],
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<String> _uploadAndGetUrl(
    File file,
    String path, {
    String? contentType,
  }) async {
    final ref = _storage.ref(path);
    final metadata = contentType != null
        ? SettableMetadata(contentType: contentType)
        : null;
    final task = await ref.putFile(file, metadata);
    if (task.state == TaskState.error) {
      throw FirebaseException(
        plugin: 'firebase_storage',
        message: 'Gagal mengunggah berkas ke $path',
      );
    }
    return ref.getDownloadURL();
  }

  String? _extractYoutubeId(String? url) {
    if (url == null || url.isEmpty) return null;
    final uri = Uri.tryParse(url);
    if (uri == null) return null;

    if (uri.host.contains('youtu.be')) {
      return uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
    }

    if (uri.queryParameters.containsKey('v')) {
      return uri.queryParameters['v'];
    }

    final segments = uri.pathSegments;
    if (segments.isNotEmpty) {
      return segments.last;
    }
    return null;
  }
}
