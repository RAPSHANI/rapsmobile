import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:uuid/uuid.dart';
import '../models/villa_model.dart';
import '../services/firebase_service.dart';
import '../services/storage_service.dart';

class PartnerScreen extends StatefulWidget {
  const PartnerScreen({super.key});

  @override
  State<PartnerScreen> createState() => _PartnerScreenState();
}

class _PartnerScreenState extends State<PartnerScreen> {
  final _formKey = GlobalKey<FormState>();
  final FirebaseService _firebaseService = FirebaseService();
  final StorageService _storageService = StorageService();
  final ImagePicker _imagePicker = ImagePicker();
  final Uuid _uuid = const Uuid();
  
  // Form controllers
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();
  final TextEditingController _hargaController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _kapasitasController = TextEditingController();
  final TextEditingController _ownerNameController = TextEditingController();
  final TextEditingController _ownerPhoneController = TextEditingController();
  final TextEditingController _youtubeUrlController = TextEditingController();
  
  // Selected files
  List<File> _selectedPhotos = [];
  File? _selectedVideo;
  File? _selectedAudio;
  
  // Selected facilities
  final List<String> _availableFacilities = [
    'WiFi Gratis',
    'Parkir',
    'AC',
    'TV',
    'Dapur',
    'Air Panas',
    'Laundry',
    'Kolam Renang',
    'Restoran',
    'Spa',
    'Gym',
    'Keamanan 24 Jam',
    'Taman',
    'BBQ Area',
    'Karaoke',
  ];
  List<String> _selectedFacilities = [];
  
  // Upload state
  bool _isUploading = false;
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
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: _buildHeader(),
            ),
            // Form
            SliverToBoxAdapter(
              child: _buildForm(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF00695C),
            Color(0xFF004D40),
          ],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.add_business,
                  color: Colors.white,
                  size: 32,
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Partner Villa',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Daftarkan villa Anda',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Colors.white, size: 20),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Lengkapi form di bawah untuk mendaftarkan villa Anda ke katalog Villa Dieng.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Basic Info Section
            _buildSectionTitle('Informasi Dasar', Icons.info),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _namaController,
              label: 'Nama Villa',
              hint: 'Masukkan nama villa',
              icon: Icons.villa,
              validator: (value) => value?.isEmpty ?? true ? 'Nama villa wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _deskripsiController,
              label: 'Deskripsi',
              hint: 'Deskripsikan villa Anda',
              icon: Icons.description,
              maxLines: 4,
              validator: (value) => value?.isEmpty ?? true ? 'Deskripsi wajib diisi' : null,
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
                    validator: (value) => value?.isEmpty ?? true ? 'Harga wajib diisi' : null,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTextField(
                    controller: _kapasitasController,
                    label: 'Kapasitas',
                    hint: '10',
                    icon: Icons.people,
                    keyboardType: TextInputType.number,
                    validator: (value) => value?.isEmpty ?? true ? 'Kapasitas wajib diisi' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _alamatController,
              label: 'Alamat',
              hint: 'Alamat lengkap villa',
              icon: Icons.location_on,
              maxLines: 2,
              validator: (value) => value?.isEmpty ?? true ? 'Alamat wajib diisi' : null,
            ),
            
            const SizedBox(height: 32),
            
            // Owner Info Section
            _buildSectionTitle('Informasi Pemilik', Icons.person),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _ownerNameController,
              label: 'Nama Pemilik',
              hint: 'Nama lengkap pemilik',
              icon: Icons.badge,
              validator: (value) => value?.isEmpty ?? true ? 'Nama pemilik wajib diisi' : null,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              controller: _ownerPhoneController,
              label: 'Nomor Telepon',
              hint: '08xxxxxxxxxx',
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
              validator: (value) => value?.isEmpty ?? true ? 'Nomor telepon wajib diisi' : null,
            ),
            
            const SizedBox(height: 32),
            
            // Facilities Section
            _buildSectionTitle('Fasilitas', Icons.star),
            const SizedBox(height: 16),
            _buildFacilitiesSelector(),
            
            const SizedBox(height: 32),
            
            // Media Section
            _buildSectionTitle('Media', Icons.perm_media),
            const SizedBox(height: 16),
            
            // Photos
            _buildMediaCard(
              title: 'Foto Villa',
              subtitle: '${_selectedPhotos.length} foto dipilih',
              icon: Icons.photo_library,
              onTap: _pickPhotos,
              preview: _selectedPhotos.isNotEmpty
                  ? _buildPhotoPreview()
                  : null,
            ),
            const SizedBox(height: 12),
            
            // Video
            _buildMediaCard(
              title: 'Video Villa',
              subtitle: _selectedVideo != null
                  ? 'Video dipilih'
                  : 'Belum ada video',
              icon: Icons.videocam,
              onTap: _pickVideo,
              hasFile: _selectedVideo != null,
            ),
            const SizedBox(height: 12),
            
            // Audio
            _buildMediaCard(
              title: 'Audio Deskripsi',
              subtitle: _selectedAudio != null
                  ? 'Audio dipilih'
                  : 'Belum ada audio',
              icon: Icons.audiotrack,
              onTap: _pickAudio,
              hasFile: _selectedAudio != null,
            ),
            const SizedBox(height: 16),
            
            // YouTube URL
            _buildTextField(
              controller: _youtubeUrlController,
              label: 'Link YouTube (Opsional)',
              hint: 'https://youtube.com/watch?v=xxx',
              icon: Icons.play_circle_fill,
            ),
            
            const SizedBox(height: 32),
            
            // Upload Progress
            if (_isUploading) _buildUploadProgress(),
            
            const SizedBox(height: 16),
            
            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: _isUploading ? null : _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: _isUploading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'Daftarkan Villa',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFE0F2F1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF00695C), size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2D3436),
          ),
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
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
        prefixIcon: Icon(icon, color: const Color(0xFF00695C)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF00695C), width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
      ),
    );
  }

  Widget _buildFacilitiesSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: _availableFacilities.map((facility) {
          final isSelected = _selectedFacilities.contains(facility);
          return FilterChip(
            label: Text(
              facility,
              style: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF00695C),
                fontSize: 12,
              ),
            ),
            selected: isSelected,
            onSelected: (selected) {
              setState(() {
                if (selected) {
                  _selectedFacilities.add(facility);
                } else {
                  _selectedFacilities.remove(facility);
                }
              });
            },
            backgroundColor: const Color(0xFFE0F2F1),
            selectedColor: const Color(0xFF00695C),
            checkmarkColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMediaCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
    Widget? preview,
    bool hasFile = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: hasFile || preview != null
                ? const Color(0xFF00695C)
                : Colors.grey.shade300,
          ),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F2F1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: const Color(0xFF00695C), size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: Color(0xFF2D3436),
                        ),
                      ),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  hasFile || preview != null ? Icons.check_circle : Icons.add_circle_outline,
                  color: hasFile || preview != null
                      ? const Color(0xFF00695C)
                      : Colors.grey,
                ),
              ],
            ),
            if (preview != null) ...[
              const SizedBox(height: 12),
              preview,
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPhotoPreview() {
    return SizedBox(
      height: 80,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _selectedPhotos.length,
        itemBuilder: (context, index) {
          return Stack(
            children: [
              Container(
                width: 80,
                height: 80,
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
                    child: const Icon(Icons.close, color: Colors.white, size: 12),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildUploadProgress() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F2F1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation(Color(0xFF00695C)),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  _uploadStatus,
                  style: const TextStyle(
                    color: Color(0xFF00695C),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Text(
                '${(_uploadProgress * 100).toStringAsFixed(0)}%',
                style: const TextStyle(
                  color: Color(0xFF00695C),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: _uploadProgress,
            backgroundColor: Colors.white,
            valueColor: const AlwaysStoppedAnimation(Color(0xFF00695C)),
          ),
        ],
      ),
    );
  }

  // File picker methods
  Future<void> _pickPhotos() async {
    try {
      final List<XFile> images = await _imagePicker.pickMultiImage(
        imageQuality: 80,
      );
      
      if (images.isNotEmpty) {
        setState(() {
          _selectedPhotos.addAll(images.map((img) => File(img.path)));
        });
      }
    } catch (e) {
      _showErrorSnackBar('Gagal memilih foto: $e');
    }
  }

  Future<void> _pickVideo() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.video,
        allowMultiple: false,
      );
      
      if (result != null && result.files.isNotEmpty) {
        setState(() {
          _selectedVideo = File(result.files.first.path!);
        });
      }
    } catch (e) {
      _showErrorSnackBar('Gagal memilih video: $e');
    }
  }

  Future<void> _pickAudio() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.audio,
        allowMultiple: false,
      );
      
      if (result != null && result.files.isNotEmpty) {
        setState(() {
          _selectedAudio = File(result.files.first.path!);
        });
      }
    } catch (e) {
      _showErrorSnackBar('Gagal memilih audio: $e');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFF00695C),
      ),
    );
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    
    if (_selectedPhotos.isEmpty) {
      _showErrorSnackBar('Pilih minimal satu foto villa');
      return;
    }
    
    setState(() {
      _isUploading = true;
      _uploadProgress = 0;
      _uploadStatus = 'Memulai upload...';
    });
    
    try {
      String villaId = _uuid.v4();
      List<String> photoUrls = [];
      String? videoUrl;
      String? audioUrl;
      
      // Upload photos
      setState(() {
        _uploadStatus = 'Mengupload foto...';
      });
      
      for (int i = 0; i < _selectedPhotos.length; i++) {
        String? url = await _storageService.uploadPhoto(
          _selectedPhotos[i],
          villaId,
        );
        if (url != null) {
          photoUrls.add(url);
        }
        setState(() {
          _uploadProgress = (i + 1) / _selectedPhotos.length * 0.5;
        });
      }
      
      // Upload video
      if (_selectedVideo != null) {
        setState(() {
          _uploadStatus = 'Mengupload video...';
        });
        videoUrl = await _storageService.uploadVideo(_selectedVideo!, villaId);
        setState(() {
          _uploadProgress = 0.7;
        });
      }
      
      // Upload audio
      if (_selectedAudio != null) {
        setState(() {
          _uploadStatus = 'Mengupload audio...';
        });
        audioUrl = await _storageService.uploadAudio(_selectedAudio!, villaId);
        setState(() {
          _uploadProgress = 0.85;
        });
      }
      
      // Save to Firestore
      setState(() {
        _uploadStatus = 'Menyimpan data villa...';
      });
      
      Villa villa = Villa(
        id: villaId,
        nama: _namaController.text,
        deskripsi: _deskripsiController.text,
        harga: double.parse(_hargaController.text),
        alamat: _alamatController.text,
        fasilitas: _selectedFacilities,
        fotoUrls: photoUrls,
        videoUrl: videoUrl,
        audioUrl: audioUrl,
        youtubeUrl: _youtubeUrlController.text.isNotEmpty
            ? _youtubeUrlController.text
            : null,
        kapasitas: int.parse(_kapasitasController.text),
        ownerName: _ownerNameController.text,
        ownerPhone: _ownerPhoneController.text,
        createdAt: DateTime.now(),
      );
      
      String? docId = await _firebaseService.addVilla(villa);
      
      setState(() {
        _uploadProgress = 1.0;
        _uploadStatus = 'Selesai!';
      });
      
      if (docId != null) {
        _showSuccessDialog();
        _resetForm();
      } else {
        throw Exception('Gagal menyimpan data villa');
      }
    } catch (e) {
      _showErrorSnackBar('Terjadi kesalahan: $e');
    } finally {
      setState(() {
        _isUploading = false;
      });
    }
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
                color: Color(0xFFE0F2F1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: Color(0xFF00695C),
                size: 64,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Berhasil!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2D3436),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Villa Anda berhasil didaftarkan ke katalog Villa Dieng.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'OK',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _resetForm() {
    _formKey.currentState?.reset();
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
      _selectedVideo = null;
      _selectedAudio = null;
      _selectedFacilities = [];
      _uploadProgress = 0;
      _uploadStatus = '';
    });
  }
}
