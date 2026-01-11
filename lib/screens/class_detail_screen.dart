import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/class_item.dart';

class ClassDetailScreen extends StatelessWidget {
  final ClassItem classItem;
  const ClassDetailScreen({super.key, required this.classItem});

  // Fitur Inovatif 1: WhatsApp
  Future<void> _launchWA(BuildContext context) async {
    // Nomor dummy, ganti sesuai kebutuhan
    final url = Uri.parse("https://wa.me/?text=Halo Pak/Bu ${classItem.teacher}, saya ingin bertanya terkait kelas ${classItem.name}.");
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Gagal membuka WhatsApp")));
    }
  }

  // Fitur Inovatif 2: Email
  Future<void> _launchEmail(BuildContext context) async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'dosen@kampus.ac.id', // Dummy email
      query: 'subject=Pertanyaan SmartClass - ${classItem.name}&body=Halo Pak/Bu ${classItem.teacher}, ...',
    );
    if (!await launchUrl(emailLaunchUri)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Gagal membuka Email")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(classItem.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade100),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Dosen Pengampu", style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                  Text(classItem.teacher, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const Divider(),
                  Text("Jadwal", style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                  Text(classItem.schedule, style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text("Deskripsi Kelas", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text(classItem.description, style: const TextStyle(height: 1.5)),
            
            const Spacer(),
            const Text("Hubungi Dosen", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _launchWA(context),
                    icon: const Icon(Icons.chat),
                    label: const Text("WhatsApp"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _launchEmail(context),
                    icon: const Icon(Icons.email),
                    label: const Text("Email"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}