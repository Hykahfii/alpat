import 'package:hive/hive.dart';

part 'profile_model.g.dart';

@HiveType(typeId: 1)
class ProfileModel extends HiveObject {
  @HiveField(0)
  String name;
  @HiveField(1)
  String npm;
  @HiveField(2)
  String major;
  @HiveField(3)
  String className;

  ProfileModel({
    required this.name,
    required this.npm,
    required this.major,
    required this.className,
  });
}