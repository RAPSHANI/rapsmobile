import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';

class StorageService {
  // Instance Firebase Storage
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final Uuid _uuid = const Uuid();

  // Reference ke folder utama
  Reference get _villaRef => _storage.ref().child('villas');

  // Upload foto villa
  Future<String?> uploadPhoto(File file, String villaId) async {
    try {
      String fileName = '${_uuid.v4()}.jpg';
      Reference ref = _villaRef.child(villaId).child('photos').child(fileName);
      
      UploadTask uploadTask = ref.putFile(
        file,
        SettableMetadata(contentType: 'image/jpeg'),
      );
      
      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();
      
      return downloadUrl;
    } catch (e) {
      print('Error uploading photo: $e');
      return null;
    }
  }

  // Upload multiple photos
  Future<List<String>> uploadPhotos(List<File> files, String villaId) async {
    List<String> urls = [];
    
    for (File file in files) {
      String? url = await uploadPhoto(file, villaId);
      if (url != null) {
        urls.add(url);
      }
    }
    
    return urls;
  }

  // Upload video villa
  Future<String?> uploadVideo(File file, String villaId) async {
    try {
      String fileName = '${_uuid.v4()}.mp4';
      Reference ref = _villaRef.child(villaId).child('videos').child(fileName);
      
      UploadTask uploadTask = ref.putFile(
        file,
        SettableMetadata(contentType: 'video/mp4'),
      );
      
      // Monitor progress upload
      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
        double progress = snapshot.bytesTransferred / snapshot.totalBytes;
        print('Video upload progress: ${(progress * 100).toStringAsFixed(2)}%');
      });
      
      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();
      
      return downloadUrl;
    } catch (e) {
      print('Error uploading video: $e');
      return null;
    }
  }

  // Upload audio deskripsi
  Future<String?> uploadAudio(File file, String villaId) async {
    try {
      String extension = file.path.split('.').last;
      String fileName = '${_uuid.v4()}.$extension';
      Reference ref = _villaRef.child(villaId).child('audio').child(fileName);
      
      String contentType = 'audio/mpeg';
      if (extension == 'wav') {
        contentType = 'audio/wav';
      } else if (extension == 'm4a') {
        contentType = 'audio/m4a';
      }
      
      UploadTask uploadTask = ref.putFile(
        file,
        SettableMetadata(contentType: contentType),
      );
      
      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();
      
      return downloadUrl;
    } catch (e) {
      print('Error uploading audio: $e');
      return null;
    }
  }

  // Upload file dengan progress callback
  Future<String?> uploadFileWithProgress(
    File file,
    String villaId,
    String folder,
    String contentType,
    Function(double) onProgress,
  ) async {
    try {
      String extension = file.path.split('.').last;
      String fileName = '${_uuid.v4()}.$extension';
      Reference ref = _villaRef.child(villaId).child(folder).child(fileName);
      
      UploadTask uploadTask = ref.putFile(
        file,
        SettableMetadata(contentType: contentType),
      );
      
      // Listen to progress
      uploadTask.snapshotEvents.listen((TaskSnapshot snapshot) {
        double progress = snapshot.bytesTransferred / snapshot.totalBytes;
        onProgress(progress);
      });
      
      TaskSnapshot snapshot = await uploadTask;
      String downloadUrl = await snapshot.ref.getDownloadURL();
      
      return downloadUrl;
    } catch (e) {
      print('Error uploading file: $e');
      return null;
    }
  }

  // Delete file dari storage
  Future<bool> deleteFile(String fileUrl) async {
    try {
      Reference ref = _storage.refFromURL(fileUrl);
      await ref.delete();
      return true;
    } catch (e) {
      print('Error deleting file: $e');
      return false;
    }
  }

  // Delete semua file villa
  Future<bool> deleteVillaFiles(String villaId) async {
    try {
      Reference villaRef = _villaRef.child(villaId);
      
      // List semua files dalam folder villa
      ListResult result = await villaRef.listAll();
      
      // Delete semua items
      for (Reference item in result.items) {
        await item.delete();
      }
      
      // Delete semua subfolder
      for (Reference prefix in result.prefixes) {
        ListResult subResult = await prefix.listAll();
        for (Reference item in subResult.items) {
          await item.delete();
        }
      }
      
      return true;
    } catch (e) {
      print('Error deleting villa files: $e');
      return false;
    }
  }
}
