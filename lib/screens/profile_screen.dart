import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = '', email = '', phone = '', bloodGroup = '', age = '';
  bool isAvailable = true;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final uid = AuthService.getCurrentUid();
    if (uid == null) {
      setState(() => _loading = false);
      return;
    }
    final d = await FirestoreService.getUserProfile(uid);
    if (!mounted) return;
    setState(() {
      if (d != null) {
        name = d['name'] ?? '';
        email = d['email'] ?? '';
        phone = d['phone'] ?? '';
        bloodGroup = d['bloodGroup'] ?? '';
        age = d['age'] ?? '';
        isAvailable = d['isAvailable'] ?? true;
      }
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(email, style: TextStyle(color: Colors.grey[600])),
                  const SizedBox(height: 20),
                  Text('Phone: $phone', style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 8),
                  Text('Blood Group: $bloodGroup', style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 8),
                  Text('Age: $age years', style: const TextStyle(fontSize: 15)),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Available to Donate', style: TextStyle(fontSize: 16)),
                      Switch(
                        value: isAvailable,
                        activeColor: Colors.green,
                        onChanged: (v) async {
                          setState(() => isAvailable = v);
                          final uid = AuthService.getCurrentUid();
                          if (uid != null) {
                            await FirestoreService.updateAvailability(uid, v);
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () async {
                        await AuthService.logout();
                        if (!mounted) return;
                        Navigator.pushNamedAndRemoveUntil(context, '/', (r) => false);
                      },
                      child: const Text('Logout', style: TextStyle(fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
