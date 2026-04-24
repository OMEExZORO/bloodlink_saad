import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/blood_request.dart';
import '../models/donor.dart';

class FirestoreService {
  static final _db = FirebaseFirestore.instance;
  static final _users = _db.collection('users');
  static final _requests = _db.collection('requests');

  static Future<void> createUserProfile({
    required String uid,
    required String name,
    required String email,
    required String phone,
    required String bloodGroup,
    required String age,
  }) async {
    await _users.doc(uid).set({
      'name': name,
      'email': email,
      'phone': phone,
      'bloodGroup': bloodGroup,
      'age': age,
      'gender': 'Not set',
      'isAvailable': true,
      'totalDonations': 0,
      'lastDonation': 'Never',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  static Future<Map<String, dynamic>?> getUserProfile(String uid) async {
    final doc = await _users.doc(uid).get();
    return doc.exists ? doc.data() as Map<String, dynamic> : null;
  }

  static Future<void> updateAvailability(String uid, bool isAvailable) async =>
      await _users.doc(uid).update({'isAvailable': isAvailable});

  static Stream<List<Donor>> getAllDonors() {
    return _users.snapshots().map((snapshot) => snapshot.docs.map((doc) {
      final d = doc.data() as Map<String, dynamic>;
      return Donor(
        id: doc.id,
        name: d['name'] ?? '',
        age: int.tryParse(d['age']?.toString() ?? '0') ?? 0,
        gender: d['gender'] ?? 'Not set',
        bloodGroup: d['bloodGroup'] ?? '',
        phone: d['phone'] ?? '',
        email: d['email'] ?? '',
        location: d['location'] ?? 'Pune, Maharashtra',
        isAvailable: d['isAvailable'] ?? true,
        lastDonation: d['lastDonation'] ?? 'Never',
        totalDonations: d['totalDonations'] ?? 0,
      );
    }).toList());
  }

  static Future<void> createRequest(BloodRequest r) async =>
      await _requests.add(r.toFirestore());

  static Stream<List<BloodRequest>> getAllRequests() {
    return _requests.orderBy('createdAt', descending: true).snapshots().map(
      (snapshot) => snapshot.docs.map((doc) =>
          BloodRequest.fromFirestore(doc.id, doc.data() as Map<String, dynamic>)
      ).toList(),
    );
  }
}
