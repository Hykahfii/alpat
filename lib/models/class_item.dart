import 'package:hive/hive.dart';

part 'class_item.g.dart'; // Akan kita generate nanti atau gunakan manual registration

@HiveType(typeId: 0)
class ClassItem extends HiveObject {
  @HiveField(0)
  String id;
  @HiveField(1)
  String name;
  @HiveField(2)
  String teacher;
  @HiveField(3)
  String schedule;
  @HiveField(4)
  String description;
  @HiveField(5)
  int colorIndex; // 0-4 untuk variasi warna banner

  ClassItem({
    required this.id,
    required this.name,
    required this.teacher,
    required this.schedule,
    required this.description,
    required this.colorIndex,
  });
}