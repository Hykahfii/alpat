import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/class_item.dart';
import 'form_class_screen.dart';
import 'class_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isGrid = false; // Toggle List/Grid
  
  // Palette warna pastel yang lebih segar
  final List<Color> bannerColors = [
    const Color(0xFF4A90E2), // Blue nice
    const Color(0xFF50C878), // Emerald green
    const Color(0xFFF5A623), // Orange nice
    const Color(0xFFE74C3C), // Red nice
    const Color(0xFF9B59B6), // Purple nice
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA), // Background abu-abu kebiruan sangat muda
      // KITA HAPUS APPBAR STANDAR, GANTI DENGAN CUSTOM HEADER DI BODY
      body: Column(
        children: [
          // --- CUSTOM HEADER SECTION ---
          Container(
            padding: const EdgeInsets.only(top: 50, left: 20, right: 20, bottom: 25),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF1565C0), Color(0xFF42A5F5)], // Gradasi Biru Keren
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
              boxShadow: [
                BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))
              ]
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Baris Atas (Sapaan & Tombol Grid)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                     Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                       children: [
                         Text(
                          "Halo, Mahasiswa!",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                                             ),
                         Text(
                          "Semester Ganjil 2025/2026",
                          style: GoogleFonts.poppins(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                       ],
                     ),
                    // Tombol Ganti Tampilan (List/Grid) dengan style baru
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(12)
                      ),
                      child: IconButton(
                        icon: Icon(isGrid ? Icons.view_list_rounded : Icons.grid_view_rounded, color: Colors.white),
                        tooltip: "Ganti Tampilan",
                        onPressed: () => setState(() => isGrid = !isGrid),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          
          // --- SECTION TITLE ---
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: Row(
              children: [
                Text(
                  "Mata Kuliah Anda",
                  style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600, color: Colors.black87),
                ),
              ],
            ),
          ),

          // --- LIST KELAS (MENGGUNAKAN EXPANDED AGAR MENGISI SISA LAYAR) ---
          Expanded(
            child: ValueListenableBuilder(
              valueListenable: Hive.box<ClassItem>('classes').listenable(),
              builder: (context, Box<ClassItem> box, _) {
                if (box.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.class_outlined, size: 80, color: Colors.grey[300]),
                        const SizedBox(height: 16),
                        Text("Belum ada kelas.", style: GoogleFonts.poppins(color: Colors.grey)),
                        Text("Tap tombol + untuk menambah.", style: GoogleFonts.poppins(color: Colors.grey)),
                      ],
                    ),
                  );
                }

                final classes = box.values.toList().cast<ClassItem>();

                return isGrid 
                    ? GridView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.75, // Sedikit lebih tinggi agar muat
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                        ),
                        itemCount: classes.length,
                        itemBuilder: (context, index) => _buildClassCard(classes[index], isGrid: true),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        itemCount: classes.length,
                        separatorBuilder: (context, index) => const SizedBox(height: 15),
                        itemBuilder: (context, index) => _buildClassCard(classes[index], isGrid: false),
                      );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context, 
          MaterialPageRoute(builder: (context) => const FormClassScreen())
        ),
        label: Text("Buat Kelas", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        icon: const Icon(Icons.add_rounded),
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 4,
      ),
    );
  }

  // --- WIDGET KARTU KELAS BARU YANG LEBIH KEREN ---
  Widget _buildClassCard(ClassItem item, {required bool isGrid}) {
    Color themeColor = bannerColors[item.colorIndex % bannerColors.length];
    
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: themeColor.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))
        ],
      ),
      child: Card(
        elevation: 0, // Kita pakai shadow manual di container agar lebih soft
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ClassDetailScreen(classItem: item),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // 1. Banner Area (Dengan hiasan background)
              Stack(
                children: [
                  Container(
                    height: isGrid ? 110 : 100,
                    padding: const EdgeInsets.all(16),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [themeColor, themeColor.withOpacity(0.85)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                item.name,
                                style: GoogleFonts.poppins(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  height: 1.2
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            PopupMenuButton<String>(
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              icon: const Icon(Icons.more_vert, color: Colors.white70),
                              onSelected: (value) {
                                if (value == 'edit') {
                                  Navigator.push(context, MaterialPageRoute(builder: (_) => FormClassScreen(classItem: item)));
                                } else if (value == 'delete') {
                                  _confirmDelete(item);
                                }
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(value: 'edit', child: Text("Edit")),
                                const PopupMenuItem(value: 'delete', child: Text("Hapus", style: TextStyle(color: Colors.red))),
                              ],
                            )
                          ],
                        ),
                        Text(
                          item.teacher,
                          style: GoogleFonts.poppins(color: Colors.white.withOpacity(0.9), fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  // Hiasan Ikon Transparan di Pojok
                  Positioned(
                    bottom: -10,
                    right: -10,
                    child: Icon(
                      Icons.book_outlined, 
                      size: 60, 
                      color: Colors.white.withOpacity(0.15)
                    )
                  ),
                ],
              ),

              // 2. Content Area (Jadwal pakai Chip & Deskripsi)
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Jadwal dalam bentuk Chip/Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: themeColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.access_time_rounded, size: 14, color: themeColor),
                          const SizedBox(width: 6),
                          Text(
                            item.schedule, 
                            style: GoogleFonts.poppins(fontSize: 12, color: themeColor, fontWeight: FontWeight.w600)
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item.description.isNotEmpty ? item.description : "Tidak ada deskripsi.",
                      maxLines: isGrid ? 2 : 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600]),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  void _confirmDelete(ClassItem item) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Hapus Kelas?"),
        content: Text("Anda yakin ingin menghapus kelas ${item.name}?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
          TextButton(
            onPressed: () {
              item.delete();
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Kelas berhasil dihapus")));
            },
            child: const Text("Hapus", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}