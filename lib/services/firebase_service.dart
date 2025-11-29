import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/villa.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Collection reference
  CollectionReference get villasCollection => _firestore.collection('villas');

  // Get all villas
  Stream<List<Villa>> getVillas() {
    return villasCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Villa.fromFirestore(doc.id, doc.data() as Map<String, dynamic>))
          .toList();
    });
  }

  // Get villa by ID
  Future<Villa?> getVillaById(String id) async {
    try {
      DocumentSnapshot doc = await villasCollection.doc(id).get();
      if (doc.exists) {
        return Villa.fromFirestore(doc.id, doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error getting villa: $e');
      return null;
    }
  }

  // Upload file to Firebase Storage
  Future<String?> uploadFile(File file, String folder, String fileName) async {
    try {
      String path = '$folder/$fileName';
      Reference ref = _storage.ref().child(path);
      UploadTask uploadTask = ref.putFile(file);
      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Error uploading file: $e');
      return null;
    }
  }

  // Add new villa
  Future<bool> addVilla({
    required String name,
    required String description,
    required double price,
    required List<File> photos,
    File? video,
    File? audio,
    String? youtubeUrl,
  }) async {
    try {
      // Upload photos
      List<String> photoUrls = [];
      for (int i = 0; i < photos.length; i++) {
        String fileName = 'photo_${DateTime.now().millisecondsSinceEpoch}_$i.jpg';
        String? url = await uploadFile(photos[i], 'villas/photos', fileName);
        if (url != null) {
          photoUrls.add(url);
        }
      }

      // Upload video if exists
      String? videoUrl;
      if (video != null) {
        String fileName = 'video_${DateTime.now().millisecondsSinceEpoch}.mp4';
        videoUrl = await uploadFile(video, 'villas/videos', fileName);
      }

      // Upload audio if exists
      String? audioUrl;
      if (audio != null) {
        String fileName = 'audio_${DateTime.now().millisecondsSinceEpoch}.mp3';
        audioUrl = await uploadFile(audio, 'villas/audios', fileName);
      }

      // Create villa document
      Villa villa = Villa(
        id: '',
        name: name,
        description: description,
        price: price,
        photoUrls: photoUrls,
        videoUrl: videoUrl,
        audioUrl: audioUrl,
        youtubeUrl: youtubeUrl,
        createdAt: DateTime.now(),
      );

      await villasCollection.add(villa.toFirestore());
      return true;
    } catch (e) {
      print('Error adding villa: $e');
      return false;
    }
  }

  // Update villa
  Future<bool> updateVilla(String id, Map<String, dynamic> data) async {
    try {
      await villasCollection.doc(id).update(data);
      return true;
    } catch (e) {
      print('Error updating villa: $e');
      return false;
    }
  }

  // Delete villa
  Future<bool> deleteVilla(String id) async {
    try {
      await villasCollection.doc(id).delete();
      return true;
    } catch (e) {
      print('Error deleting villa: $e');
      return false;
    }
  }
}
