import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import '../services/firebase_service.dart';

class PartnerScreen extends StatefulWidget {
  const PartnerScreen({Key? key}) : super(key: key);

  @override
  State<PartnerScreen> createState() => _PartnerScreenState();
}

class _PartnerScreenState extends State<PartnerScreen> {
  final _formKey = GlobalKey<FormState>();
  final FirebaseService _firebaseService = FirebaseService();
  final ImagePicker _imagePicker = ImagePicker();

  // Form Controllers
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();
  final TextEditingController _hargaController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _kapasitasController = TextEditingController();
  final TextEditingController _ownerNameController = TextEditingController();
  final TextEditingController _ownerPhoneController = TextEditingController();
  final TextEditingController _youtubeUrlController = TextEditingController();

  // Selected Files
  List<File> _selectedPhotos = [];
  File? _selectedAudio;
  File? _selectedVideo;

  // Fasilitas
  final List<String> _availableFasilitas = [
    'WiFi',
    'AC',
    'TV',
    'Dapur',
    'Parkir',
    'Kolam Renang',
    'Kamar Mandi',
    'Taman',
    'BBQ',
  ];
  final List<String> _selectedFasilitas = [];

  // Loading state
  bool _isLoading = false;
  double _uploadProgress = 0;
  String _uploadStatus = '';

  @override
  void dispose() {
    _namaController.dispose();
    _deskripsiController.dispose();
    _hargaController.dispose();
    _alamatController.dispose();
    _kapasitasController.dispose();
    _ownerNameController.dispose();
    _ownerPhoneController.dispose();
    _youtubeUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Partner - Tambah Villa'),
        backgroundColor: const Color(0xFF1A5F7A),
        elevation: 0,
      ),
      body: Stack(
        children: [
          // Background gradient
          Container(
            height: 100,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF1A5F7A),
                  Color(0xFFF5F5F5),
                ],
              ),
            ),
          ),
          // Form Content
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Card
                  _buildHeaderCard(),
                  const SizedBox(height: 20),

                  // Basic Info Section
                  _buildSectionCard(
                    title: 'Informasi Dasar',
                    icon: Icons.info_outline,
                    child: Column(
                      children: [
                        _buildTextField(
                          controller: _namaController,
                          label: 'Nama Villa',
                          hint: 'Masukkan nama villa',
                          icon: Icons.villa,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Nama villa harus diisi';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _alamatController,
                          label: 'Alamat',
                          hint: 'Masukkan alamat lengkap',
                          icon: Icons.location_on,
                          maxLines: 2,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Alamat harus diisi';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _deskripsiController,
                          label: 'Deskripsi',
                          hint: 'Deskripsikan villa Anda',
                          icon: Icons.description,
                          maxLines: 4,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Deskripsi harus diisi';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _hargaController,
                                label: 'Harga/Malam',
                                hint: '500000',
                                icon: Icons.attach_money,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Harga harus diisi';
                                  }
                                  return null;
                                },
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _buildTextField(
                                controller: _kapasitasController,
                                label: 'Kapasitas',
                                hint: '6',
                                icon: Icons.people,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Kapasitas harus diisi';
                                  }
                                  return null;
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Owner Info Section
                  _buildSectionCard(
                    title: 'Informasi Pemilik',
                    icon: Icons.person,
                    child: Column(
                      children: [
                        _buildTextField(
                          controller: _ownerNameController,
                          label: 'Nama Pemilik',
                          hint: 'Masukkan nama Anda',
                          icon: Icons.badge,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Nama pemilik harus diisi';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        _buildTextField(
                          controller: _ownerPhoneController,
                          label: 'Nomor WhatsApp',
                          hint: '628123456789',
                          icon: Icons.phone,
                          keyboardType: TextInputType.phone,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Nomor telepon harus diisi';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Fasilitas Section
                  _buildSectionCard(
                    title: 'Fasilitas',
                    icon: Icons.grid_view,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: _availableFasilitas.map((fasilitas) {
                        final isSelected =
                            _selectedFasilitas.contains(fasilitas);
                        return FilterChip(
                          label: Text(fasilitas),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                _selectedFasilitas.add(fasilitas);
                              } else {
                                _selectedFasilitas.remove(fasilitas);
                              }
                            });
                          },
                          selectedColor: const Color(0xFF57C5B6),
                          checkmarkColor: Colors.white,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : Colors.grey[700],
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Photo Upload Section
                  _buildSectionCard(
                    title: 'Foto Villa',
                    icon: Icons.photo_library,
                    child: Column(
                      children: [
                        // Selected Photos Preview
                        if (_selectedPhotos.isNotEmpty)
                          Container(
                            height: 120,
                            margin: const EdgeInsets.only(bottom: 16),
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: _selectedPhotos.length,
                              itemBuilder: (context, index) {
                                return Stack(
                                  children: [
                                    Container(
                                      width: 120,
                                      margin: const EdgeInsets.only(right: 8),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        image: DecorationImage(
                                          image: FileImage(_selectedPhotos[index]),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      top: 4,
                                      right: 12,
                                      child: GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            _selectedPhotos.removeAt(index);
                                          });
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(4),
                                          decoration: const BoxDecoration(
                                            color: Colors.red,
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.close,
                                            color: Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        // Upload Button
                        _buildUploadButton(
                          icon: Icons.add_photo_alternate,
                          label: 'Pilih Foto (${_selectedPhotos.length}/10)',
                          onTap: _pickPhotos,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Audio Upload Section
                  _buildSectionCard(
                    title: 'Audio Deskripsi',
                    icon: Icons.audiotrack,
                    child: Column(
                      children: [
                        if (_selectedAudio != null)
                          Container(
                            padding: const EdgeInsets.all(12),
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5F3),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.audiotrack,
                                    color: Color(0xFF1A5F7A)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _selectedAudio!.path.split('/').last,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close, color: Colors.red),
                                  onPressed: () {
                                    setState(() {
                                      _selectedAudio = null;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        _buildUploadButton(
                          icon: Icons.mic,
                          label: _selectedAudio == null
                              ? 'Pilih File Audio'
                              : 'Ganti Audio',
                          onTap: _pickAudio,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Format: MP3, WAV, M4A (Max 10MB)',
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Video Upload Section
                  _buildSectionCard(
                    title: 'Video Villa',
                    icon: Icons.videocam,
                    child: Column(
                      children: [
                        if (_selectedVideo != null)
                          Container(
                            padding: const EdgeInsets.all(12),
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F5F3),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.videocam,
                                    color: Color(0xFF1A5F7A)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _selectedVideo!.path.split('/').last,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.close, color: Colors.red),
                                  onPressed: () {
                                    setState(() {
                                      _selectedVideo = null;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        _buildUploadButton(
                          icon: Icons.video_library,
                          label: _selectedVideo == null
                              ? 'Pilih File Video'
                              : 'Ganti Video',
                          onTap: _pickVideo,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Format: MP4, MOV (Max 50MB)',
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // YouTube URL Section
                  _buildSectionCard(
                    title: 'Video YouTube (Opsional)',
                    icon: Icons.play_circle_filled,
                    child: _buildTextField(
                      controller: _youtubeUrlController,
                      label: 'URL YouTube',
                      hint: 'https://youtube.com/watch?v=...',
                      icon: Icons.link,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Submit Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _submitVilla,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: const Color(0xFF1A5F7A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: 4,
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : const Text(
                              'Daftarkan Villa',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // Loading Overlay
          if (_isLoading)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  margin: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CircularProgressIndicator(
                        value: _uploadProgress > 0 ? _uploadProgress : null,
                        color: const Color(0xFF1A5F7A),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        _uploadStatus,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (_uploadProgress > 0) ...[
                        const SizedBox(height: 8),
                        Text(
                          '${(_uploadProgress * 100).toStringAsFixed(0)}%',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A5F7A),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5F3),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.add_business,
              size: 40,
              color: Color(0xFF1A5F7A),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daftarkan Villa Anda',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Isi form berikut untuk mendaftarkan villa ke katalog',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: const Color(0xFF1A5F7A), size: 24),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D3436),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: const Color(0xFF1A5F7A)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF1A5F7A), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        filled: true,
        fillColor: Colors.grey[50],
      ),
    );
  }

  Widget _buildUploadButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey[300]!,
            style: BorderStyle.solid,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF1A5F7A)),
            const SizedBox(width: 12),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF1A5F7A),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // File Picker Methods
  Future<void> _pickPhotos() async {
    try {
      final List<XFile>? images = await _imagePicker.pickMultiImage(
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (images != null) {
        setState(() {
          for (var image in images) {
            if (_selectedPhotos.length < 10) {
              _selectedPhotos.add(File(image.path));
            }
          }
        });
      }
    } catch (e) {
      _showErrorSnackBar('Gagal memilih foto: $e');
    }
  }

  Future<void> _pickAudio() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
        allowMultiple: false,
      );

      if (result != null) {
        File file = File(result.files.single.path!);
        // Check file size (max 10MB)
        int fileSizeInBytes = await file.length();
        if (fileSizeInBytes > 10 * 1024 * 1024) {
          _showErrorSnackBar('Ukuran file audio maksimal 10MB');
          return;
        }
        setState(() {
          _selectedAudio = file;
        });
      }
    } catch (e) {
      _showErrorSnackBar('Gagal memilih audio: $e');
    }
  }

  Future<void> _pickVideo() async {
    try {
      final XFile? video = await _imagePicker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 5),
      );

      if (video != null) {
        File file = File(video.path);
        // Check file size (max 50MB)
        int fileSizeInBytes = await file.length();
        if (fileSizeInBytes > 50 * 1024 * 1024) {
          _showErrorSnackBar('Ukuran file video maksimal 50MB');
          return;
        }
        setState(() {
          _selectedVideo = file;
        });
      }
    } catch (e) {
      _showErrorSnackBar('Gagal memilih video: $e');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  // Submit Villa
  Future<void> _submitVilla() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedPhotos.isEmpty) {
      _showErrorSnackBar('Minimal 1 foto villa harus diupload');
      return;
    }

    setState(() {
      _isLoading = true;
      _uploadProgress = 0;
      _uploadStatus = 'Mempersiapkan upload...';
    });

    try {
      // Generate temporary villa ID for storage paths
      String tempVillaId = DateTime.now().millisecondsSinceEpoch.toString();

      // Upload photos
      setState(() {
        _uploadStatus = 'Mengupload foto...';
      });
      List<String> photoUrls = [];
      for (int i = 0; i < _selectedPhotos.length; i++) {
        String? url = await _firebaseService.uploadVillaPhoto(
          _selectedPhotos[i],
          tempVillaId,
        );
        if (url != null) {
          photoUrls.add(url);
        }
        setState(() {
          _uploadProgress = (i + 1) / (_selectedPhotos.length + 2);
        });
      }

      // Upload audio if selected
      String? audioUrl;
      if (_selectedAudio != null) {
        setState(() {
          _uploadStatus = 'Mengupload audio...';
        });
        audioUrl = await _firebaseService.uploadVillaAudio(
          _selectedAudio!,
          tempVillaId,
        );
      }

      // Upload video if selected
      String? videoUrl;
      if (_selectedVideo != null) {
        setState(() {
          _uploadStatus = 'Mengupload video...';
          _uploadProgress = 0.8;
        });
        videoUrl = await _firebaseService.uploadVillaVideo(
          _selectedVideo!,
          tempVillaId,
        );
      }

      // Prepare villa data
      setState(() {
        _uploadStatus = 'Menyimpan data villa...';
        _uploadProgress = 0.95;
      });

      Map<String, dynamic> villaData = {
        'nama': _namaController.text.trim(),
        'deskripsi': _deskripsiController.text.trim(),
        'harga': int.tryParse(_hargaController.text.trim()) ?? 0,
        'alamat': _alamatController.text.trim(),
        'kapasitas': int.tryParse(_kapasitasController.text.trim()) ?? 0,
        'ownerName': _ownerNameController.text.trim(),
        'ownerPhone': _ownerPhoneController.text.trim(),
        'fasilitas': _selectedFasilitas,
        'fotoUrls': photoUrls,
        'audioUrl': audioUrl,
        'videoUrl': videoUrl,
        'youtubeUrl': _youtubeUrlController.text.trim().isEmpty
            ? null
            : _youtubeUrlController.text.trim(),
        'rating': 0.0,
      };

      // Save to Firestore
      String? villaId = await _firebaseService.addVilla(villaData);

      if (villaId != null) {
        setState(() {
          _uploadProgress = 1.0;
          _uploadStatus = 'Berhasil!';
        });

        await Future.delayed(const Duration(milliseconds: 500));

        // Reset form
        _resetForm();

        _showSuccessSnackBar('Villa berhasil didaftarkan!');

        // Show success dialog
        _showSuccessDialog();
      } else {
        throw Exception('Gagal menyimpan data villa');
      }
    } catch (e) {
      _showErrorSnackBar('Gagal mendaftarkan villa: $e');
    } finally {
      setState(() {
        _isLoading = false;
        _uploadProgress = 0;
        _uploadStatus = '';
      });
    }
  }

  void _resetForm() {
    _namaController.clear();
    _deskripsiController.clear();
    _hargaController.clear();
    _alamatController.clear();
    _kapasitasController.clear();
    _ownerNameController.clear();
    _ownerPhoneController.clear();
    _youtubeUrlController.clear();
    setState(() {
      _selectedPhotos = [];
      _selectedAudio = null;
      _selectedVideo = null;
      _selectedFasilitas.clear();
    });
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: const BoxDecoration(
                color: Color(0xFFE8F5F3),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Color(0xFF159895),
                size: 60,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Berhasil!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Villa Anda telah berhasil didaftarkan ke katalog.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: const Color(0xFF1A5F7A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'OK',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
