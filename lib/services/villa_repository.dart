import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/villa.dart';

class VillaRepository {
  VillaRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _villasRef =>
      _firestore.collection('villas');

  Stream<List<Villa>> streamVillas() {
    return _villasRef
        .orderBy('pricePerNight', descending: false)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map(Villa.fromDocument).toList(growable: false));
  }

  Stream<Villa?> streamVillaById(String id) {
    return _villasRef.doc(id).snapshots().map((doc) {
      if (!doc.exists) return null;
      return Villa.fromDocument(doc);
    });
  }

  Future<Villa?> fetchVilla(String id) async {
    final doc = await _villasRef.doc(id).get();
    if (!doc.exists) return null;
    return Villa.fromDocument(doc);
  }

  Future<void> upsertVilla(Villa villa) async {
    await _villasRef.doc(villa.id).set(villa.toMap(), SetOptions(merge: true));
  }
}
