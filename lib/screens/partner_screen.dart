import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import '../services/firebase_service.dart';

class PartnerScreen extends StatefulWidget {
  @override
  _PartnerScreenState createState() => _PartnerScreenState();
}

class _PartnerScreenState extends State<PartnerScreen> {
  final _formKey = GlobalKey<FormState>();
  final FirebaseService _firebaseService = FirebaseService();
  final ImagePicker _imagePicker = ImagePicker();

  // Form controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _youtubeUrlController = TextEditingController();

  // Files
  List<File> _photoFiles = [];
  File? _videoFile;
  File? _audioFile;

  bool _isUploading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _youtubeUrlController.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    try {
      final List<XFile>? images = await _imagePicker.pickMultiImage();
      if (images != null) {
        setState(() {
          _photoFiles = images.map((xfile) => File(xfile.path)).toList();
        });
      }
    } catch (e) {
      _showErrorDialog('Error memilih foto: $e');
    }
  }

  Future<void> _pickVideo() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.video,
      );
      if (result != null) {
        setState(() {
          _videoFile = File(result.files.single.path!);
        });
      }
    } catch (e) {
      _showErrorDialog('Error memilih video: $e');
    }
  }

  Future<void> _pickAudio() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
      );
      if (result != null) {
        setState(() {
          _audioFile = File(result.files.single.path!);
        });
      }
    } catch (e) {
      _showErrorDialog('Error memilih audio: $e');
    }
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_photoFiles.isEmpty) {
      _showErrorDialog('Minimal upload 1 foto villa');
      return;
    }

    setState(() {
      _isUploading = true;
    });

    try {
      double price = double.parse(_priceController.text.replaceAll(RegExp(r'[^0-9]'), ''));
      
      bool success = await _firebaseService.addVilla(
        name: _nameController.text,
        description: _descriptionController.text,
        price: price,
        photos: _photoFiles,
        video: _videoFile,
        audio: _audioFile,
        youtubeUrl: _youtubeUrlController.text.isNotEmpty 
            ? _youtubeUrlController.text 
            : null,
      );

      setState(() {
        _isUploading = false;
      });

      if (success) {
        _showSuccessDialog();
        _clearForm();
      } else {
        _showErrorDialog('Gagal menambahkan villa. Silakan coba lagi.');
      }
    } catch (e) {
      setState(() {
        _isUploading = false;
      });
      _showErrorDialog('Error: $e');
    }
  }

  void _clearForm() {
    _nameController.clear();
    _descriptionController.clear();
    _priceController.clear();
    _youtubeUrlController.clear();
    setState(() {
      _photoFiles = [];
      _videoFile = null;
      _audioFile = null;
    });
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 32),
            SizedBox(width: 12),
            Text('Berhasil'),
          ],
        ),
        content: Text('Villa berhasil ditambahkan!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.error, color: Colors.red, size: 32),
            SizedBox(width: 12),
            Text('Error'),
          ],
        ),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Partner - Upload Villa'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Card(
                    color: Theme.of(context).primaryColor.withOpacity(0.1),
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Theme.of(context).primaryColor,
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Isi form di bawah untuk menambahkan villa baru',
                              style: TextStyle(
                                color: Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),

                  // Name
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Nama Villa *',
                      hintText: 'Contoh: Villa Dieng Indah',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.villa),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Nama villa harus diisi';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),

                  // Price
                  TextFormField(
                    controller: _priceController,
                    decoration: InputDecoration(
                      labelText: 'Harga per Malam *',
                      hintText: 'Contoh: 500000',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.attach_money),
                      prefixText: 'Rp ',
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Harga harus diisi';
                      }
                      if (double.tryParse(value.replaceAll(RegExp(r'[^0-9]'), '')) == null) {
                        return 'Harga harus berupa angka';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),

                  // Description
                  TextFormField(
                    controller: _descriptionController,
                    decoration: InputDecoration(
                      labelText: 'Deskripsi *',
                      hintText: 'Deskripsikan villa Anda...',
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    maxLines: 5,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Deskripsi harus diisi';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),

                  // YouTube URL
                  TextFormField(
                    controller: _youtubeUrlController,
                    decoration: InputDecoration(
                      labelText: 'URL Video YouTube (Opsional)',
                      hintText: 'https://www.youtube.com/watch?v=...',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.video_library),
                    ),
                  ),
                  SizedBox(height: 24),

                  // Photos
                  Text(
                    'Foto Villa *',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  _buildFileUploadCard(
                    icon: Icons.photo_library,
                    title: _photoFiles.isEmpty
                        ? 'Upload Foto Villa'
                        : '${_photoFiles.length} foto dipilih',
                    subtitle: _photoFiles.isEmpty
                        ? 'Pilih satu atau lebih foto'
                        : 'Tap untuk ubah',
                    onTap: _pickImages,
                    hasFile: _photoFiles.isNotEmpty,
                  ),
                  SizedBox(height: 16),

                  // Video
                  Text(
                    'Video Villa (Opsional)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  _buildFileUploadCard(
                    icon: Icons.videocam,
                    title: _videoFile == null
                        ? 'Upload Video Villa'
                        : 'Video dipilih',
                    subtitle: _videoFile == null
                        ? 'File MP4, MOV, dll'
                        : _videoFile!.path.split('/').last,
                    onTap: _pickVideo,
                    hasFile: _videoFile != null,
                  ),
                  SizedBox(height: 16),

                  // Audio
                  Text(
                    'Audio Deskripsi (Opsional)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  _buildFileUploadCard(
                    icon: Icons.audiotrack,
                    title: _audioFile == null
                        ? 'Upload Audio Deskripsi'
                        : 'Audio dipilih',
                    subtitle: _audioFile == null
                        ? 'File MP3, WAV, dll'
                        : _audioFile!.path.split('/').last,
                    onTap: _pickAudio,
                    hasFile: _audioFile != null,
                  ),
                  SizedBox(height: 32),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _isUploading ? null : _submitForm,
                      child: Text(
                        'TAMBAH VILLA',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Loading overlay
          if (_isUploading)
            Container(
              color: Colors.black54,
              child: Center(
                child: Card(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SpinKitFadingCircle(
                          color: Theme.of(context).primaryColor,
                          size: 50,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Mengupload data villa...',
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Mohon tunggu',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFileUploadCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool hasFile,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: hasFile
                      ? Colors.green.withOpacity(0.1)
                      : Theme.of(context).primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: hasFile ? Colors.green : Theme.of(context).primaryColor,
                  size: 32,
                ),
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}
