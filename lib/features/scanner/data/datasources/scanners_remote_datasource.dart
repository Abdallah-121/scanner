import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/firebase/firebase_collections.dart';
import '../models/scanner_model.dart';

abstract class ScannersRemoteDataSource {
  Future<List<ScannerModel>> getActiveScanners();

  Future<List<ScannerModel>> getAllScanners();

  Future<void> createScanner({
    required String name,
    required String description,
  });

  Future<void> toggleScannerStatus({
    required String scannerId,
    required bool isActive,
  });
}

class ScannersRemoteDataSourceImpl implements ScannersRemoteDataSource {
  const ScannersRemoteDataSourceImpl({required FirebaseFirestore firestore})
    : _firestore = firestore;

  final FirebaseFirestore _firestore;

  @override
  Future<List<ScannerModel>> getActiveScanners() async {
    final snapshot = await _firestore
        .collection(FirebaseCollections.scanners)
        .where('isActive', isEqualTo: true)
        .get();

    final scanners = snapshot.docs.map((doc) {
      return ScannerModel.fromMap(id: doc.id, map: doc.data());
    }).toList();

    scanners.sort((a, b) => a.name.compareTo(b.name));

    return scanners;
  }

  @override
  Future<List<ScannerModel>> getAllScanners() async {
    final snapshot = await _firestore
        .collection(FirebaseCollections.scanners)
        .get();

    final scanners = snapshot.docs.map((doc) {
      return ScannerModel.fromMap(id: doc.id, map: doc.data());
    }).toList();

    scanners.sort((a, b) => a.name.compareTo(b.name));

    return scanners;
  }

  @override
  Future<void> createScanner({
    required String name,
    required String description,
  }) async {
    final docRef = _firestore.collection(FirebaseCollections.scanners).doc();

    await docRef.set({
      'id': docRef.id,
      'name': name.trim(),
      'description': description.trim(),
      'isActive': true,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> toggleScannerStatus({
    required String scannerId,
    required bool isActive,
  }) {
    return _firestore
        .collection(FirebaseCollections.scanners)
        .doc(scannerId)
        .update({
          'isActive': isActive,
          'updatedAt': FieldValue.serverTimestamp(),
        });
  }
}
