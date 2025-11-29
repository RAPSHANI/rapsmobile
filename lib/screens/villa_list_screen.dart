import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:intl/intl.dart';
import '../models/villa.dart';
import '../services/firebase_service.dart';
import 'villa_detail_screen.dart';

class VillaListScreen extends StatelessWidget {
  final FirebaseService _firebaseService = FirebaseService();
  final NumberFormat currencyFormat = NumberFormat.currency(
    locale: 'id_ID',
    symbol: 'Rp ',
    decimalDigits: 0,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Villa Dieng'),
        centerTitle: true,
      ),
      body: StreamBuilder<List<Villa>>(
        stream: _firebaseService.getVillas(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: SpinKitFadingCircle(
                color: Theme.of(context).primaryColor,
                size: 50.0,
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, size: 64, color: Colors.red),
                  SizedBox(height: 16),
                  Text(
                    'Error: ${snapshot.error}',
                    style: TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.villa_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Belum ada villa',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tambahkan villa melalui menu Partner',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            );
          }

          List<Villa> villas = snapshot.data!;

          return ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: villas.length,
            itemBuilder: (context, index) {
              Villa villa = villas[index];
              return _buildVillaCard(context, villa);
            },
          );
        },
      ),
    );
  }

  Widget _buildVillaCard(BuildContext context, Villa villa) {
    return Card(
      margin: EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => VillaDetailScreen(villa: villa),
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: villa.photoUrls.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: villa.photoUrls[0],
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 200,
                        color: Colors.grey[300],
                        child: Center(
                          child: SpinKitFadingCircle(
                            color: Theme.of(context).primaryColor,
                            size: 30,
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 200,
                        color: Colors.grey[300],
                        child: Icon(Icons.error, size: 50, color: Colors.red),
                      ),
                    )
                  : Container(
                      height: 200,
                      color: Colors.grey[300],
                      child: Icon(
                        Icons.villa,
                        size: 80,
                        color: Colors.grey[600],
                      ),
                    ),
            ),

            // Content
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name
                  Text(
                    villa.name,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),

                  // Price
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${currencyFormat.format(villa.price)} / malam',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 12),

                  // Description preview
                  Text(
                    villa.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 12),

                  // Features indicators
                  Row(
                    children: [
                      if (villa.photoUrls.length > 1) ...[
                        Icon(Icons.photo_library, size: 16, color: Colors.grey),
                        SizedBox(width: 4),
                        Text('${villa.photoUrls.length} foto', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        SizedBox(width: 16),
                      ],
                      if (villa.videoUrl != null) ...[
                        Icon(Icons.videocam, size: 16, color: Colors.grey),
                        SizedBox(width: 4),
                        Text('Video', style: TextStyle(fontSize: 12, color: Colors.grey)),
                        SizedBox(width: 16),
                      ],
                      if (villa.audioUrl != null) ...[
                        Icon(Icons.audiotrack, size: 16, color: Colors.grey),
                        SizedBox(width: 4),
                        Text('Audio', style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
