import 'package:cloud_firestore/cloud_firestore.dart';

class Villa {
  const Villa({
    required this.id,
    required this.name,
    required this.pricePerNight,
    required this.description,
    required this.thumbnailUrl,
    required this.galleryUrls,
    required this.facilities,
    required this.highlights,
    this.audioUrl,
    this.videoUrl,
    this.youtubeVideoId,
    this.location,
    this.createdAt,
  });

  final String id;
  final String name;
  final double pricePerNight;
  final String description;
  final String thumbnailUrl;
  final List<String> galleryUrls;
  final List<String> facilities;
  final List<String> highlights;
  final String? audioUrl;
  final String? videoUrl;
  final String? youtubeVideoId;
  final String? location;
  final DateTime? createdAt;

  factory Villa.fromDocument(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    return Villa(
      id: doc.id,
      name: data['name'] as String? ?? 'Villa tanpa nama',
      pricePerNight: _toDouble(data['pricePerNight']) ?? 0,
      description: data['description'] as String? ?? '-',
      thumbnailUrl: data['thumbnailUrl'] as String? ?? '',
      galleryUrls: _stringListFrom(data['galleryUrls']),
      facilities: _stringListFrom(data['facilities']),
      highlights: _stringListFrom(data['highlights']),
      audioUrl: data['audioUrl'] as String?,
      videoUrl: data['videoUrl'] as String?,
      youtubeVideoId: data['youtubeVideoId'] as String?,
      location: data['location'] as String?,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'pricePerNight': pricePerNight,
      'description': description,
      'thumbnailUrl': thumbnailUrl,
      'galleryUrls': galleryUrls,
      'facilities': facilities,
      'highlights': highlights,
      'audioUrl': audioUrl,
      'videoUrl': videoUrl,
      'youtubeVideoId': youtubeVideoId,
      'location': location,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : FieldValue.serverTimestamp(),
    };
  }

  static double? _toDouble(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }

  static List<String> _stringListFrom(dynamic raw) {
    if (raw == null) return const <String>[];
    if (raw is List) {
      return raw.whereType<String>().toList(growable: false);
    }
    return const <String>[];
  }
}
