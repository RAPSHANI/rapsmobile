import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../services/partner_service.dart';

class PartnerPage extends StatefulWidget {
  const PartnerPage({super.key});

  @override
  State<PartnerPage> createState() => _PartnerPageState();
}

class _PartnerPageState extends State<PartnerPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();
  final _facilitiesController = TextEditingController();
  final _highlightsController = TextEditingController();
  final _youtubeController = TextEditingController();

  File? _coverImage;
  final List<File> _galleryImages = [];
  File? _audioFile;
  File? _videoFile;

  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    _facilitiesController.dispose();
    _highlightsController.dispose();
    _youtubeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Partner Villa'),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Unggah villa Anda untuk tampil di katalog Dieng.',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                _buildTextField(
                  controller: _nameController,
                  label: 'Nama Villa',
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Nama wajib diisi' : null,
                ),
                _buildTextField(
                  controller: _priceController,
                  label: 'Harga per malam (contoh: 550000)',
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Harga wajib diisi';
                    }
                    return double.tryParse(value) == null
                        ? 'Masukkan angka yang valid'
                        : null;
                  },
                ),
                _buildTextField(
                  controller: _locationController,
                  label: 'Lokasi',
                ),
                _buildTextField(
                  controller: _descriptionController,
                  label: 'Deskripsi lengkap',
                  maxLines: 4,
                  validator: (value) => value == null || value.length < 20
                      ? 'Tuliskan deskripsi minimal 20 karakter'
                      : null,
                ),
                _buildTextField(
                  controller: _facilitiesController,
                  label: 'Fasilitas (pisahkan dengan koma)',
                ),
                _buildTextField(
                  controller: _highlightsController,
                  label: 'Highlight (contoh: view sunrise, api unggun)',
                ),
                _buildTextField(
                  controller: _youtubeController,
                  label: 'URL video YouTube (opsional)',
                ),
                const SizedBox(height: 16),
                _buildMediaPicker(
                  title: 'Foto Utama',
                  description: 'Foto utama akan tampil pada katalog.',
                  file: _coverImage,
                  onPick: _pickCoverImage,
                  onRemove: () => setState(() => _coverImage = null),
                ),
                const SizedBox(height: 16),
                _buildGalleryPicker(),
                const SizedBox(height: 16),
                _buildFilePicker(
                  title: 'Audio Deskripsi (mp3/wav)',
                  file: _audioFile,
                  onPick: () => _pickFile(FileType.custom, ['mp3', 'wav'], (file) {
                    setState(() => _audioFile = file);
                  }),
                  onRemove: () => setState(() => _audioFile = null),
                ),
                const SizedBox(height: 16),
                _buildFilePicker(
                  title: 'Video Promosi (mp4)',
                  file: _videoFile,
                  onPick: () => _pickFile(FileType.video, ['mp4', 'mov'], (file) {
                    setState(() => _videoFile = file);
                  }),
                  onRemove: () => setState(() => _videoFile = null),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _isSubmitting ? null : _submit,
                    icon: _isSubmitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.cloud_upload),
                    label: Text(_isSubmitting ? 'Mengunggah...' : 'Kirim Data Villa'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    int maxLines = 1,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }

  Widget _buildMediaPicker({
    required String title,
    required String description,
    required File? file,
    required VoidCallback onPick,
    required VoidCallback onRemove,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(description),
            const SizedBox(height: 12),
            if (file != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.file(
                  file,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                FilledButton.icon(
                  onPressed: onPick,
                  icon: const Icon(Icons.photo_library_outlined),
                  label: Text(file == null ? 'Pilih Foto' : 'Ganti Foto'),
                ),
                const SizedBox(width: 12),
                if (file != null)
                  TextButton.icon(
                    onPressed: onRemove,
                    icon: const Icon(Icons.delete_outline),
                    label: const Text('Hapus'),
                  ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildGalleryPicker() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Galeri Foto', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            const Text('Anda dapat menambahkan hingga 5 foto tambahan.'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _galleryImages
                  .map(
                    (file) => Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            file,
                            width: 90,
                            height: 90,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Positioned(
                          right: -8,
                          top: -8,
                          child: IconButton(
                            icon: const Icon(Icons.close, size: 18),
                            onPressed: () {
                              setState(() => _galleryImages.remove(file));
                            },
                          ),
                        ),
                      ],
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _galleryImages.length >= 5 ? null : _pickGalleryImages,
              icon: const Icon(Icons.collections_outlined),
              label: const Text('Tambah Foto'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilePicker({
    required String title,
    required File? file,
    required VoidCallback onPick,
    required VoidCallback onRemove,
  }) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(file?.path.split('/').last ?? 'Belum ada berkas'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: const Icon(Icons.attach_file),
              onPressed: onPick,
            ),
            if (file != null)
              IconButton(
                icon: const Icon(Icons.delete_outline),
                onPressed: onRemove,
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickCoverImage() async {
    final picker = ImagePicker();
    final result = await picker.pickImage(source: ImageSource.gallery, imageQuality: 85);
    if (result == null) return;
    final file = _fileFromPath(result.path);
    if (file == null) return;
    setState(() => _coverImage = file);
  }

  Future<void> _pickGalleryImages() async {
    final picker = ImagePicker();
    final results = await picker.pickMultiImage(imageQuality: 85);
    if (results == null) return;
    for (final image in results) {
      if (_galleryImages.length >= 5) break;
      final file = _fileFromPath(image.path);
      if (file != null) {
        setState(() => _galleryImages.add(file));
      }
    }
  }

  Future<void> _pickFile(
    FileType fileType,
    List<String> extensions,
    void Function(File file) onSelected,
  ) async {
    final result = await FilePicker.platform.pickFiles(
      type: fileType,
      allowedExtensions: extensions,
    );
    if (result == null || result.files.isEmpty) return;
    final path = result.files.single.path;
    final file = _fileFromPath(path);
    if (file == null) return;
    onSelected(file);
  }

  File? _fileFromPath(String? path) {
    if (path == null) {
      if (kIsWeb) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pemilihan berkas belum didukung di Web/FlutLab. Gunakan perangkat mobile.'),
          ),
        );
      }
      return null;
    }
    return File(path);
  }

  Future<void> _submit() async {
    final service = context.read<PartnerService>();
    if (!_formKey.currentState!.validate()) return;
    if (_coverImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Foto utama wajib diunggah.')),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      final facilities = _splitText(_facilitiesController.text);
      final highlights = _splitText(_highlightsController.text);
      final price = double.parse(_priceController.text);

      await service.createVillaListing(
        name: _nameController.text.trim(),
        pricePerNight: price,
        description: _descriptionController.text.trim(),
        location: _locationController.text.trim().isEmpty
            ? null
            : _locationController.text.trim(),
        coverImage: _coverImage!,
        galleryImages: _galleryImages,
        audioFile: _audioFile,
        videoFile: _videoFile,
        youtubeUrl: _youtubeController.text.trim().isEmpty
            ? null
            : _youtubeController.text.trim(),
        facilities: facilities,
        highlights: highlights,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data villa berhasil dikirim.')), 
      );
      _resetForm();
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal mengirim data: $error')),
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _priceController.clear();
    _descriptionController.clear();
    _locationController.clear();
    _facilitiesController.clear();
    _highlightsController.clear();
    _youtubeController.clear();
    setState(() {
      _coverImage = null;
      _galleryImages.clear();
      _audioFile = null;
      _videoFile = null;
    });
  }

  List<String> _splitText(String text) {
    return text
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }
}
