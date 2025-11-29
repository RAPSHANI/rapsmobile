import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import '../models/villa.dart';
import '../services/firebase_service.dart';

class PartnerScreen extends StatefulWidget {
  @override
  _PartnerScreenState createState() => _PartnerScreenState();
}

class _PartnerScreenState extends State<PartnerScreen> {
  final _formKey = GlobalKey<FormState>();
  final FirebaseService _firebaseService = FirebaseService();
  
  // Form controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _capacityController = TextEditingController();
  final TextEditingController _ownerNameController = TextEditingController();
  final TextEditingController _ownerPhoneController = TextEditingController();
  final TextEditingController _youtubeUrlController = TextEditingController();
  
  List<File> _selectedImages = [];
  File? _selectedVideo;
  File? _selectedAudio;
  List<String> _facilities = [];
  final TextEditingController _facilityController = TextEditingController();
  
  bool _isLoading = false;
  
  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _locationController.dispose();
    _capacityController.dispose();
    _ownerNameController.dispose();
    _ownerPhoneController.dispose();
    _youtubeUrlController.dispose();
    _facilityController.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    final ImagePicker picker = ImagePicker();
    try {
      final List<XFile>? images = await picker.pickMultiImage();
      if (images != null && images.isNotEmpty) {
        setState(() {
          _selectedImages.addAll(images.map((xfile) => File(xfile.path)));
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memilih gambar: $e')),
      );
    }
  }

  Future<void> _pickVideo() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.video,
      );
      if (result != null) {
        setState(() {
          _selectedVideo = File(result.files.single.path!);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memilih video: $e')),
      );
    }
  }

  Future<void> _pickAudio() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
      );
      if (result != null) {
        setState(() {
          _selectedAudio = File(result.files.single.path!);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal memilih audio: $e')),
      );
    }
  }

  void _addFacility() {
    if (_facilityController.text.isNotEmpty) {
      setState(() {
        _facilities.add(_facilityController.text);
        _facilityController.clear();
      });
    }
  }

  void _removeFacility(int index) {
    setState(() {
      _facilities.removeAt(index);
    });
  }

  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
    });
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedImages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Minimal upload 1 foto villa')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Upload images
      List<String> photoUrls = await _firebaseService.uploadMultipleFiles(
        _selectedImages,
        'villas/photos',
      );

      // Upload video if selected
      String? videoUrl;
      if (_selectedVideo != null) {
        videoUrl = await _firebaseService.uploadFile(
          _selectedVideo!,
          'villas/videos',
        );
      }

      // Upload audio if selected
      String? audioUrl;
      if (_selectedAudio != null) {
        audioUrl = await _firebaseService.uploadFile(
          _selectedAudio!,
          'villas/audios',
        );
      }

      // Create Villa object
      Villa villa = Villa(
        id: '',
        name: _nameController.text,
        description: _descriptionController.text,
        price: double.parse(_priceController.text),
        photoUrls: photoUrls,
        videoUrl: videoUrl,
        audioUrl: audioUrl,
        youtubeUrl: _youtubeUrlController.text.isNotEmpty
            ? _youtubeUrlController.text
            : null,
        location: _locationController.text,
        capacity: int.parse(_capacityController.text),
        facilities: _facilities,
        createdAt: DateTime.now(),
        ownerName: _ownerNameController.text,
        ownerPhone: _ownerPhoneController.text,
      );

      // Add to Firestore
      String? villaId = await _firebaseService.addVilla(villa);

      if (villaId != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Villa berhasil ditambahkan!'),
            backgroundColor: Colors.green,
          ),
        );
        _clearForm();
      } else {
        throw Exception('Gagal menyimpan data villa');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  void _clearForm() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _descriptionController.clear();
    _priceController.clear();
    _locationController.clear();
    _capacityController.clear();
    _ownerNameController.clear();
    _ownerPhoneController.clear();
    _youtubeUrlController.clear();
    _facilityController.clear();
    setState(() {
      _selectedImages.clear();
      _selectedVideo = null;
      _selectedAudio = null;
      _facilities.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Partner - Tambah Villa'),
        centerTitle: true,
      ),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Mengunggah data villa...'),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Information Card
                    Card(
                      color: Colors.blue[50],
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Icon(Icons.info, color: Color(0xFF1976D2)),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                'Lengkapi form di bawah untuk menambahkan villa Anda ke katalog',
                                style: TextStyle(fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 24),

                    // Villa Name
                    _buildTextField(
                      controller: _nameController,
                      label: 'Nama Villa',
                      hint: 'Contoh: Villa Dieng Indah',
                      icon: Icons.villa,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama villa harus diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),

                    // Description
                    _buildTextField(
                      controller: _descriptionController,
                      label: 'Deskripsi',
                      hint: 'Deskripsikan villa Anda...',
                      icon: Icons.description,
                      maxLines: 5,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Deskripsi harus diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),

                    // Price
                    _buildTextField(
                      controller: _priceController,
                      label: 'Harga per Malam (Rp)',
                      hint: 'Contoh: 500000',
                      icon: Icons.money,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Harga harus diisi';
                        }
                        if (double.tryParse(value) == null) {
                          return 'Harga harus berupa angka';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),

                    // Location
                    _buildTextField(
                      controller: _locationController,
                      label: 'Lokasi',
                      hint: 'Contoh: Dieng Kulon, Banjarnegara',
                      icon: Icons.location_on,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Lokasi harus diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),

                    // Capacity
                    _buildTextField(
                      controller: _capacityController,
                      label: 'Kapasitas (orang)',
                      hint: 'Contoh: 6',
                      icon: Icons.people,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Kapasitas harus diisi';
                        }
                        if (int.tryParse(value) == null) {
                          return 'Kapasitas harus berupa angka';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24),

                    // Facilities
                    _buildSectionTitle('Fasilitas'),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _facilityController,
                            decoration: InputDecoration(
                              hintText: 'Tambah fasilitas',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: _addFacility,
                          child: Icon(Icons.add),
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.all(16),
                          ),
                        ),
                      ],
                    ),
                    if (_facilities.isNotEmpty) ...[
                      SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: _facilities.asMap().entries.map((entry) {
                          return Chip(
                            label: Text(entry.value),
                            deleteIcon: Icon(Icons.close, size: 18),
                            onDeleted: () => _removeFacility(entry.key),
                            backgroundColor: Colors.blue[50],
                            labelStyle: TextStyle(color: Color(0xFF1976D2)),
                          );
                        }).toList(),
                      ),
                    ],
                    SizedBox(height: 24),

                    // Photos
                    _buildSectionTitle('Foto Villa (wajib)'),
                    _buildUploadButton(
                      'Pilih Foto',
                      Icons.photo_library,
                      _pickImages,
                    ),
                    if (_selectedImages.isNotEmpty) ...[
                      SizedBox(height: 12),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                        ),
                        itemCount: _selectedImages.length,
                        itemBuilder: (context, index) {
                          return Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.file(
                                  _selectedImages[index],
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  height: double.infinity,
                                ),
                              ),
                              Positioned(
                                top: 4,
                                right: 4,
                                child: GestureDetector(
                                  onTap: () => _removeImage(index),
                                  child: Container(
                                    padding: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.close,
                                      size: 16,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                    SizedBox(height: 24),

                    // Video
                    _buildSectionTitle('Video Villa (opsional)'),
                    _buildUploadButton(
                      _selectedVideo == null ? 'Pilih Video' : 'Video terpilih',
                      Icons.video_library,
                      _pickVideo,
                    ),
                    if (_selectedVideo != null) ...[
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _selectedVideo!.path.split('/').last,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.close, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                _selectedVideo = null;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                    SizedBox(height: 16),

                    // YouTube URL
                    _buildTextField(
                      controller: _youtubeUrlController,
                      label: 'Link YouTube (opsional)',
                      hint: 'https://youtube.com/watch?v=...',
                      icon: Icons.play_circle,
                    ),
                    SizedBox(height: 24),

                    // Audio
                    _buildSectionTitle('Audio Deskripsi (opsional)'),
                    _buildUploadButton(
                      _selectedAudio == null ? 'Pilih Audio' : 'Audio terpilih',
                      Icons.audiotrack,
                      _pickAudio,
                    ),
                    if (_selectedAudio != null) ...[
                      SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _selectedAudio!.path.split('/').last,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.close, color: Colors.red),
                            onPressed: () {
                              setState(() {
                                _selectedAudio = null;
                              });
                            },
                          ),
                        ],
                      ),
                    ],
                    SizedBox(height: 24),

                    // Owner Information
                    _buildSectionTitle('Informasi Pemilik'),
                    _buildTextField(
                      controller: _ownerNameController,
                      label: 'Nama Pemilik',
                      hint: 'Nama lengkap',
                      icon: Icons.person,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nama pemilik harus diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16),
                    _buildTextField(
                      controller: _ownerPhoneController,
                      label: 'Nomor Telepon',
                      hint: '08xxxxxxxxxx',
                      icon: Icons.phone,
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Nomor telepon harus diisi';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 32),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submitForm,
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Text(
                            'Tambahkan Villa',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    );
  }

  Widget _buildUploadButton(String text, IconData icon, VoidCallback onPressed) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(text),
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        side: BorderSide(color: Color(0xFF1976D2)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
