// ============================================================================
// models/appointment_model.dart
// ============================================================================
class AppointmentModel {
  final String id;
  final String doctorName;
  final String specialty;
  final String date;
  final String time;
  final bool hasImage;
  final String? imageUrl;

  AppointmentModel({
    required this.id,
    required this.doctorName,
    required this.specialty,
    required this.date,
    required this.time,
    this.hasImage = false,
    this.imageUrl,
  });

  // Helper method to format display time
  String get displayTime => time;

  // Helper method to format display date
  String get displayDate => date;
}
