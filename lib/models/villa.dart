class Villa {
  final String id;
  final String name;
  final String description;
  final double price;
  final List<String> photoUrls;
  final String? videoUrl;
  final String? audioUrl;
  final String? youtubeUrl;
  final String location;
  final int capacity;
  final List<String> facilities;
  final DateTime createdAt;
  final String ownerName;
  final String ownerPhone;

  Villa({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.photoUrls,
    this.videoUrl,
    this.audioUrl,
    this.youtubeUrl,
    required this.location,
    required this.capacity,
    required this.facilities,
    required this.createdAt,
    required this.ownerName,
    required this.ownerPhone,
  });

  factory Villa.fromMap(String id, Map<String, dynamic> data) {
    return Villa(
      id: id,
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      photoUrls: List<String>.from(data['photoUrls'] ?? []),
      videoUrl: data['videoUrl'],
      audioUrl: data['audioUrl'],
      youtubeUrl: data['youtubeUrl'],
      location: data['location'] ?? 'Dieng',
      capacity: data['capacity'] ?? 0,
      facilities: List<String>.from(data['facilities'] ?? []),
      createdAt: data['createdAt']?.toDate() ?? DateTime.now(),
      ownerName: data['ownerName'] ?? '',
      ownerPhone: data['ownerPhone'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'photoUrls': photoUrls,
      'videoUrl': videoUrl,
      'audioUrl': audioUrl,
      'youtubeUrl': youtubeUrl,
      'location': location,
      'capacity': capacity,
      'facilities': facilities,
      'createdAt': createdAt,
      'ownerName': ownerName,
      'ownerPhone': ownerPhone,
    };
  }
}
