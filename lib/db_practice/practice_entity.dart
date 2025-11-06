import 'package:intl/intl.dart';

class PracticeEntity {
  int id;
  DateTime createdTime;
  int type;
  int usedSecond;
  String speed;
  String progress;
  String accuracy;

  PracticeEntity(
      {required this.id,
      required this.createdTime,
        required this.type,
      required this.usedSecond,
      required this.speed,
      required this.progress,
      required this.accuracy});

  factory PracticeEntity.fromJson(Map<String, dynamic> json) {
    return PracticeEntity(
      id: json['id'],
      createdTime: DateTime.parse(json['createdTime']),
      type: json['type'],
      usedSecond: json['usedSecond'],
      speed: json['speed'],
      progress: json['progress'],
      accuracy: json['accuracy'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'createdTime': createdTime.toIso8601String(),
      'type': type,
      'usedSecond': usedSecond,
      'speed': speed,
      'progress': progress,
      'accuracy': accuracy,
    };
  }

  String get createdTimeStr => DateFormat('MM/dd/yyyy HH:mm').format(createdTime);

  String get usedTimeStr {
    final hours = usedSecond ~/ 3600;
    final minutes = (usedSecond % 3600) ~/ 60;
    final seconds = usedSecond % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }
}
