import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '../models/villa_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // Collection reference
  CollectionReference get _villasCollection => _firestore.collection('villas');

  // ==================== FIRESTORE OPERATIONS ====================

  // Mendapatkan semua villa
  Stream<List<Villa>> getVillas() {
    return _villasCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Villa.fromFirestore(doc)).toList();
    });
  }

  // Mendapatkan villa berdasarkan ID
  Future<Villa?> getVillaById(String id) async {
    try {
      DocumentSnapshot doc = await _villasCollection.doc(id).get();
      if (doc.exists) {
        return Villa.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting villa: $e');
      return null;
    }
  }

  // Menambahkan villa baru
  Future<String?> addVilla(Map<String, dynamic> villaData) async {
    try {
      villaData['createdAt'] = FieldValue.serverTimestamp();
      DocumentReference docRef = await _villasCollection.add(villaData);
      return docRef.id;
    } catch (e) {
      print('Error adding villa: $e');
      return null;
    }
  }

  // Update villa
  Future<bool> updateVilla(String id, Map<String, dynamic> villaData) async {
    try {
      await _villasCollection.doc(id).update(villaData);
      return true;
    } catch (e) {
      print('Error updating villa: $e');
      return false;
    }
  }

  // Hapus villa
  Future<bool> deleteVilla(String id) async {
    try {
      await _villasCollection.doc(id).delete();
      return true;
    } catch (e) {
      print('Error deleting villa: $e');
      return false;
    }
  }

  // ==================== STORAGE OPERATIONS ====================

  // Upload file ke Firebase Storage
  Future<String?> uploadFile({
    required File file,
    required String folder,
    required String fileName,
    Function(double)? onProgress,
  }) async {
    try {
      String path = '$folder/$fileName';
      Reference ref = _storage.ref().child(path);

      UploadTask uploadTask = ref.putFile(file);

      // Listen to upload progress
      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
        double progress = snapshot.bytesTransferred / snapshot.totalBytes;
        if (onProgress != null) {
          onProgress(progress);
        }
      });

      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Error uploading file: $e');
      return null;
    }
  }

  // Upload foto villa
  Future<String?> uploadVillaPhoto(File file, String villaId) async {
    String fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
    return await uploadFile(
      file: file,
      folder: 'villas/$villaId/photos',
      fileName: fileName,
    );
  }

  // Upload audio villa
  Future<String?> uploadVillaAudio(File file, String villaId) async {
    String fileName = '${DateTime.now().millisecondsSinceEpoch}.mp3';
    return await uploadFile(
      file: file,
      folder: 'villas/$villaId/audio',
      fileName: fileName,
    );
  }

  // Upload video villa
  Future<String?> uploadVillaVideo(File file, String villaId) async {
    String fileName = '${DateTime.now().millisecondsSinceEpoch}.mp4';
    return await uploadFile(
      file: file,
      folder: 'villas/$villaId/videos',
      fileName: fileName,
    );
  }

  // Upload multiple photos
  Future<List<String>> uploadMultiplePhotos(
      List<File> files, String villaId) async {
    List<String> urls = [];
    for (int i = 0; i < files.length; i++) {
      String? url = await uploadVillaPhoto(files[i], villaId);
      if (url != null) {
        urls.add(url);
      }
    }
    return urls;
  }

  // Hapus file dari Storage
  Future<bool> deleteFile(String url) async {
    try {
      Reference ref = _storage.refFromURL(url);
      await ref.delete();
      return true;
    } catch (e) {
      print('Error deleting file: $e');
      return false;
    }
  }

  // ==================== SEARCH & FILTER ====================

  // Cari villa berdasarkan nama
  Stream<List<Villa>> searchVillas(String query) {
    return _villasCollection
        .where('nama', isGreaterThanOrEqualTo: query)
        .where('nama', isLessThanOrEqualTo: query + '\uf8ff')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Villa.fromFirestore(doc)).toList();
    });
  }

  // Filter villa berdasarkan harga
  Stream<List<Villa>> filterVillasByPrice(int minPrice, int maxPrice) {
    return _villasCollection
        .where('harga', isGreaterThanOrEqualTo: minPrice)
        .where('harga', isLessThanOrEqualTo: maxPrice)
        .orderBy('harga')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Villa.fromFirestore(doc)).toList();
    });
  }
}
