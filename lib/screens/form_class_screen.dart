import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/class_item.dart';

class FormClassScreen extends StatefulWidget {
  final ClassItem? classItem; // Jika null = Add, jika ada = Edit
  const FormClassScreen({super.key, this.classItem});

  @override
  State<FormClassScreen> createState() => _FormClassScreenState();
}

class _FormClassScreenState extends State<FormClassScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameCtrl;
  late TextEditingController _teacherCtrl;
  late TextEditingController _scheduleCtrl;
  late TextEditingController _descCtrl;
  int _selectedColorIndex = 0;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.classItem?.name ?? '');
    _teacherCtrl = TextEditingController(text: widget.classItem?.teacher ?? '');
    _scheduleCtrl = TextEditingController(text: widget.classItem?.schedule ?? '');
    _descCtrl = TextEditingController(text: widget.classItem?.description ?? '');
    _selectedColorIndex = widget.classItem?.colorIndex ?? 0;
  }

  void _saveData() {
    if (_formKey.currentState!.validate()) {
      final box = Hive.box<ClassItem>('classes');
      
      if (widget.classItem != null) {
        // Mode Edit
        widget.classItem!.name = _nameCtrl.text;
        widget.classItem!.teacher = _teacherCtrl.text;
        widget.classItem!.schedule = _scheduleCtrl.text;
        widget.classItem!.description = _descCtrl.text;
        widget.classItem!.colorIndex = _selectedColorIndex;
        widget.classItem!.save();
      } else {
        // Mode Add
        final newItem = ClassItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: _nameCtrl.text,
          teacher: _teacherCtrl.text,
          schedule: _scheduleCtrl.text,
          description: _descCtrl.text,
          colorIndex: _selectedColorIndex,
        );
        box.add(newItem);
      }
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.classItem == null ? "Buat Kelas" : "Edit Kelas")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Nama Mata Kuliah', border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _teacherCtrl,
                decoration: const InputDecoration(labelText: 'Nama Dosen', border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _scheduleCtrl,
                decoration: const InputDecoration(labelText: 'Jadwal (ex: Senin, 08:00)', border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'Deskripsi', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 20),
              const Text("Pilih Tema Warna:", style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(5, (index) {
                  final colors = [
                    const Color(0xFF4285F4), const Color(0xFF34A853),
                    const Color(0xFFF4B400), const Color(0xFFDB4437), const Color(0xFF9C27B0)
                  ];
                  return GestureDetector(
                    onTap: () => setState(() => _selectedColorIndex = index),
                    child: CircleAvatar(
                      backgroundColor: colors[index],
                      radius: 20,
                      child: _selectedColorIndex == index ? const Icon(Icons.check, color: Colors.white) : null,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _saveData,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue[700], foregroundColor: Colors.white),
                  child: const Text("SIMPAN"),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}