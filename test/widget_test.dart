import 'package:flutter_test/flutter_test.dart';
import 'package:bloodd_cp/models/blood_request.dart';

void main() {
  test('BloodRequest map serialization keeps key fields', () {
    final request = BloodRequest(
      id: 'r1',
      patientName: 'Aarav',
      hospital: 'City Hospital',
      bloodGroup: 'O+',
      contact: '9999999999',
      urgency: 'urgent',
      units: '2',
      location: 'Pune, Maharashtra',
      timeAgo: 'Just now',
      notes: 'Critical case',
      status: 'active',
      createdBy: 'uid_123',
      createdAt: DateTime(2026, 4, 8),
    );

    final map = request.toMap();
    final rebuilt = BloodRequest.fromMap(map);

    expect(rebuilt.patientName, 'Aarav');
    expect(rebuilt.bloodGroup, 'O+');
    expect(rebuilt.urgency, 'urgent');
    expect(rebuilt.createdBy, 'uid_123');
    expect(rebuilt.isActive, isTrue);
  });
}
