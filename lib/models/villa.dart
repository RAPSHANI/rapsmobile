class Villa {
  final String id;
  final String name;
  final String description;
  final double price;
  final List<String> photoUrls;
  final String? videoUrl;
  final String? audioUrl;
  final String? youtubeUrl;
  final DateTime createdAt;

  Villa({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.photoUrls,
    this.videoUrl,
    this.audioUrl,
    this.youtubeUrl,
    required this.createdAt,
  });

  factory Villa.fromFirestore(String id, Map<String, dynamic> data) {
    return Villa(
      id: id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      photoUrls: List<String>.from(data['photoUrls'] ?? []),
      videoUrl: data['videoUrl'],
      audioUrl: data['audioUrl'],
      youtubeUrl: data['youtubeUrl'],
      createdAt: data['createdAt']?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'photoUrls': photoUrls,
      'videoUrl': videoUrl,
      'audioUrl': audioUrl,
      'youtubeUrl': youtubeUrl,
      'createdAt': createdAt,
    };
  }
}
