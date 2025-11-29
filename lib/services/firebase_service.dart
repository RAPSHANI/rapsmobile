import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/villa_model.dart';

class FirebaseService {
  // Instance Firestore
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  // Collection reference untuk villa
  CollectionReference get _villaCollection => _firestore.collection('villas');

  // Stream untuk mendapatkan semua villa (real-time)
  Stream<List<Villa>> getVillasStream() {
    return _villaCollection
        .where('isActive', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) => Villa.fromFirestore(doc)).toList();
        });
  }

  // Get semua villa (Future/sekali ambil)
  Future<List<Villa>> getAllVillas() async {
    try {
      QuerySnapshot snapshot = await _villaCollection
          .where('isActive', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .get();
      
      return snapshot.docs.map((doc) => Villa.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error getting villas: $e');
      return [];
    }
  }

  // Get villa berdasarkan ID
  Future<Villa?> getVillaById(String id) async {
    try {
      DocumentSnapshot doc = await _villaCollection.doc(id).get();
      if (doc.exists) {
        return Villa.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      print('Error getting villa: $e');
      return null;
    }
  }

  // Tambah villa baru
  Future<String?> addVilla(Villa villa) async {
    try {
      DocumentReference docRef = await _villaCollection.add(villa.toMap());
      return docRef.id;
    } catch (e) {
      print('Error adding villa: $e');
      return null;
    }
  }

  // Update villa
  Future<bool> updateVilla(String id, Map<String, dynamic> data) async {
    try {
      await _villaCollection.doc(id).update(data);
      return true;
    } catch (e) {
      print('Error updating villa: $e');
      return false;
    }
  }

  // Delete villa (soft delete - set isActive = false)
  Future<bool> deleteVilla(String id) async {
    try {
      await _villaCollection.doc(id).update({'isActive': false});
      return true;
    } catch (e) {
      print('Error deleting villa: $e');
      return false;
    }
  }

  // Search villa berdasarkan nama
  Future<List<Villa>> searchVillas(String query) async {
    try {
      QuerySnapshot snapshot = await _villaCollection
          .where('isActive', isEqualTo: true)
          .get();
      
      List<Villa> allVillas = snapshot.docs
          .map((doc) => Villa.fromFirestore(doc))
          .toList();
      
      // Filter berdasarkan nama (case insensitive)
      return allVillas.where((villa) => 
        villa.nama.toLowerCase().contains(query.toLowerCase()) ||
        villa.alamat.toLowerCase().contains(query.toLowerCase())
      ).toList();
    } catch (e) {
      print('Error searching villas: $e');
      return [];
    }
  }

  // Filter villa berdasarkan range harga
  Future<List<Villa>> filterByPrice(double minPrice, double maxPrice) async {
    try {
      QuerySnapshot snapshot = await _villaCollection
          .where('isActive', isEqualTo: true)
          .where('harga', isGreaterThanOrEqualTo: minPrice)
          .where('harga', isLessThanOrEqualTo: maxPrice)
          .get();
      
      return snapshot.docs.map((doc) => Villa.fromFirestore(doc)).toList();
    } catch (e) {
      print('Error filtering villas: $e');
      return [];
    }
  }
}
