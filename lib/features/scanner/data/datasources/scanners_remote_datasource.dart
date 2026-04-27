import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/firebase/firebase_collections.dart';
import '../models/scanner_model.dart';

abstract class ScannersRemoteDataSource {
  Future<List<ScannerModel>> getActiveScanners();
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
        .orderBy('createdAt', descending: false)
        .get();

    return snapshot.docs.map((doc) {
      return ScannerModel.fromMap(id: doc.id, map: doc.data());
    }).toList();
  }
}
