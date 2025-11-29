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
          .map((doc) => Villa.fromMap(doc.id, doc.data() as Map<String, dynamic>))
          .toList();
    });
  }

  // Get single villa
  Future<Villa?> getVilla(String id) async {
    try {
      DocumentSnapshot doc = await villasCollection.doc(id).get();
      if (doc.exists) {
        return Villa.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }
      return null;
    } catch (e) {
      print('Error getting villa: $e');
      return null;
    }
  }

  // Add new villa
  Future<String?> addVilla(Villa villa) async {
    try {
      DocumentReference docRef = await villasCollection.add(villa.toMap());
      return docRef.id;
    } catch (e) {
      print('Error adding villa: $e');
      return null;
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

  // Upload file to Firebase Storage
  Future<String?> uploadFile(File file, String path) async {
    try {
      String fileName = '${DateTime.now().millisecondsSinceEpoch}_${file.path.split('/').last}';
      Reference ref = _storage.ref().child('$path/$fileName');
      
      UploadTask uploadTask = ref.putFile(file);
      TaskSnapshot snapshot = await uploadTask;
      
      String downloadUrl = await snapshot.ref.getDownloadURL();
      return downloadUrl;
    } catch (e) {
      print('Error uploading file: $e');
      return null;
    }
  }

  // Upload multiple files
  Future<List<String>> uploadMultipleFiles(List<File> files, String path) async {
    List<String> urls = [];
    for (File file in files) {
      String? url = await uploadFile(file, path);
      if (url != null) {
        urls.add(url);
      }
    }
    return urls;
  }

  // Delete file from Firebase Storage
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
}
