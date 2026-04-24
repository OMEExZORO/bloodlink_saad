import 'package:cloud_firestore/cloud_firestore.dart';

class BloodRequest {
  final String id, patientName, hospital, bloodGroup, contact,
      urgency, units, notes, location, timeAgo, createdBy;
  String status;
  final DateTime createdAt;

  BloodRequest({
    required this.id, required this.patientName, required this.hospital,
    required this.bloodGroup, required this.contact, required this.urgency,
    required this.units, required this.location, required this.timeAgo,
    this.notes = '', this.status = 'active', this.createdBy = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() => {
    'id': id, 'patientName': patientName, 'hospital': hospital,
    'bloodGroup': bloodGroup, 'contact': contact, 'urgency': urgency,
    'units': units, 'notes': notes, 'location': location,
    'timeAgo': timeAgo, 'status': status, 'createdBy': createdBy,
    'createdAt': createdAt.toIso8601String(),
  };

  factory BloodRequest.fromMap(Map<String, dynamic> m) => BloodRequest(
    id: m['id'] ?? '', patientName: m['patientName'] ?? '',
    hospital: m['hospital'] ?? '', bloodGroup: m['bloodGroup'] ?? '',
    contact: m['contact'] ?? '', urgency: m['urgency'] ?? 'normal',
    units: m['units'] ?? '1', notes: m['notes'] ?? '',
    location: m['location'] ?? '', timeAgo: m['timeAgo'] ?? '',
    status: m['status'] ?? 'active', createdBy: m['createdBy'] ?? '',
    createdAt: m['createdAt'] != null ? DateTime.parse(m['createdAt']) : DateTime.now(),
  );

  Map<String, dynamic> toFirestore() => {
    'patientName': patientName, 'hospital': hospital,
    'bloodGroup': bloodGroup, 'contact': contact,
    'urgency': urgency, 'units': units, 'notes': notes,
    'location': location, 'status': status, 'createdBy': createdBy,
    'createdAt': FieldValue.serverTimestamp(),
  };

  factory BloodRequest.fromFirestore(String docId, Map<String, dynamic> d) {
    String timeAgo = 'Just now';
    if (d['createdAt'] != null) {
      final diff = DateTime.now().difference((d['createdAt'] as Timestamp).toDate());
      if (diff.inDays > 0) timeAgo = '${diff.inDays}d ago';
      else if (diff.inHours > 0) timeAgo = '${diff.inHours}h ago';
      else if (diff.inMinutes > 0) timeAgo = '${diff.inMinutes}m ago';
    }
    return BloodRequest(
      id: docId, patientName: d['patientName'] ?? '',
      hospital: d['hospital'] ?? '', bloodGroup: d['bloodGroup'] ?? '',
      contact: d['contact'] ?? '', urgency: d['urgency'] ?? 'normal',
      units: d['units'] ?? '1', notes: d['notes'] ?? '',
      location: d['location'] ?? '', timeAgo: timeAgo,
      status: d['status'] ?? 'active', createdBy: d['createdBy'] ?? '',
      createdAt: d['createdAt'] != null
          ? (d['createdAt'] as Timestamp).toDate() : DateTime.now(),
    );
  }

  bool get isUrgent => urgency == 'urgent';
  bool get isActive => status == 'active';
}
