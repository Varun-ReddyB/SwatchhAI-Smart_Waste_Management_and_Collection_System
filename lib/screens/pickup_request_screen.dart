import 'dart:io';
import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

class PickupRequestScreen extends StatefulWidget {
  const PickupRequestScreen({super.key});

  @override
  State<PickupRequestScreen> createState() => _PickupRequestScreenState();
}

class _PickupRequestScreenState extends State<PickupRequestScreen> {
  XFile? _pickedImage;
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _descController = TextEditingController();

  bool _loading = false;
  String? _location;

  // 🎨 SwachhAI Theme Colors
  static const Color primaryColor = Color(0xFF6A1B9A);
  static const Color secondaryColor = Color(0xFF283593);
  static const Color accentColor = Color(0xFFE1BEE7);

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
  }

  // 📷 Pick Image
  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(
      source: kIsWeb ? ImageSource.gallery : ImageSource.camera,
      imageQuality: 85,
    );

    if (pickedFile != null && mounted) {
      setState(() => _pickedImage = pickedFile);
    }
  }

  // 📍 Get Live Location
  Future<void> _getLocation() async {
    try {
      bool enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        _showSnack("Location services are disabled");
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showSnack("Location permission denied");
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        _showSnack("Location permission permanently denied");
        return;
      }

      Position pos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      setState(() {
        _location = "${pos.latitude}, ${pos.longitude}";
      });
    } catch (e) {
      _showSnack("Location error: $e");
    }
  }

  // 🚛 Submit Pickup Request
  Future<void> _submitPickupRequest() async {
    if (_pickedImage == null || _location == null) {
      _showSnack("Please add waste image and location");
      return;
    }

    setState(() => _loading = true);

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception("User not logged in");

      final imageUrl = await _uploadImageWithFallback(_pickedImage!);

      await FirebaseFirestore.instance
          .collection('pickup_requests')
          .add({
        "userId": user.uid,
        "imageUrl": imageUrl,
        "location": _location,
        "description": _descController.text.trim(),
        "status": "Pending",
        "createdAt": FieldValue.serverTimestamp(),
      });

      _showSnack("Pickup request submitted successfully!");

      setState(() {
        _pickedImage = null;
        _location = null;
        _descController.clear();
      });
    } catch (e) {
      _showSnack("Request failed: $e");
    } finally {
      setState(() => _loading = false);
    }
  }

  // ☁️ Upload Image → Firebase (fallback ImgBB)
  Future<String> _uploadImageWithFallback(XFile image) async {
    final fileName =
        "pickup_requests/${DateTime.now().millisecondsSinceEpoch}.jpg";
    final ref = FirebaseStorage.instance.ref().child(fileName);

    try {
      UploadTask task;

      if (kIsWeb) {
        task = ref.putData(await image.readAsBytes());
      } else {
        task = ref.putFile(File(image.path));
      }

      final snapshot = await task;
      return await snapshot.ref.getDownloadURL();
    } catch (_) {
      return await _uploadToImgBB(image);
    }
  }

  // 🌐 ImgBB fallback (optional but impressive)
  Future<String> _uploadToImgBB(XFile image) async {
    const apiKey = "YOUR_IMGBB_API_KEY";
    final request = http.MultipartRequest(
      "POST",
      Uri.parse("https://api.imgbb.com/1/upload?key=$apiKey"),
    );
    request.files
        .add(await http.MultipartFile.fromPath("image", image.path));

    final response = await request.send();
    final body = json.decode(await response.stream.bytesToString());
    return body['data']['url'];
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Request Waste Pickup"),
        backgroundColor: primaryColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _imagePreview(),
            const SizedBox(height: 16),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.camera_alt),
                    label: Text(kIsWeb ? "Select Image" : "Capture Image"),
                    onPressed: _pickImage,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: secondaryColor),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.location_on),
                    label: const Text("Get Location"),
                    onPressed: _getLocation,
                    style: ElevatedButton.styleFrom(
                        backgroundColor: secondaryColor),
                  ),
                ),
              ],
            ),

            if (_location != null) ...[
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading:
                      const Icon(Icons.my_location, color: primaryColor),
                  title: Text("Location: $_location"),
                ),
              ),
            ],

            const SizedBox(height: 20),

            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Waste Description (optional)",
                prefixIcon:
                    const Icon(Icons.description, color: primaryColor),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),

            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: _loading ? null : _submitPickupRequest,
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryColor,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: _loading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      "Submit Pickup Request",
                      style: TextStyle(fontSize: 18),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePreview() {
    if (_pickedImage == null) {
      return Container(
        height: 200,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: accentColor.withOpacity(0.3),
        ),
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.image, size: 60, color: primaryColor),
              SizedBox(height: 8),
              Text("No image selected"),
            ],
          ),
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: kIsWeb
          ? Image.network(_pickedImage!.path,
              height: 200, width: double.infinity, fit: BoxFit.cover)
          : Image.file(File(_pickedImage!.path),
              height: 200, width: double.infinity, fit: BoxFit.cover),
    );
  }
}
