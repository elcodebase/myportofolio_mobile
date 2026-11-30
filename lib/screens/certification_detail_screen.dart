import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/certification.dart';
import 'package:myportofolio_mobile/utils/format_date.dart';

class CertificationDetailScreen extends StatelessWidget {
  const CertificationDetailScreen({required this.certification, super.key});

  final Certification certification;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(certification.title)),
      body: ListView(
        children: [
          ListTile(
            title: const Text('ID'),
            subtitle: Text(certification.id ?? '-'),
          ),
          ListTile(
            title: const Text('Nama Sertifikasi'),
            subtitle: Text(certification.title),
          ),
          ListTile(
            title: const Text('Diterbitkan Oleh'),
            subtitle: Text(certification.issuer),
          ),
          ListTile(
            title: const Text('URL Kredensial'),
            subtitle: Text(
              certification.credentialUrl.isEmpty
                  ? '-'
                  : certification.credentialUrl,
            ),
          ),
          ListTile(
            title: const Text('Tanggal Terbit'),
            subtitle: Text(formatDate(certification.issuedAt)),
          ),
          ListTile(
            title: const Text('Terverifikasi'),
            subtitle: Text(certification.isVerified ? 'Ya' : 'Tidak'),
          ),
          ListTile(
            title: const Text('Jumlah Star'),
            subtitle: Text('${certification.starCount}'),
          ),
        ],
      ),
    );
  }
}
