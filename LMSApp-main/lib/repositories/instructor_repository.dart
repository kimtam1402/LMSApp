
import 'dart:core';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_application_1/models/user_model.dart';

class InstructorRepository {
  final _firestore = FirebaseFirestore.instance;

  Future<UserModel?> getInstructorByIds(String instructorId) async {
    try {
      final doc = await _firestore.collection('users').doc(instructorId).get();
      if (!doc.exists) {
        return null;
      }
      return UserModel.fromFirestore(doc);
    } catch (e) {
      throw Exception('Failed to get instructor: $e');
    }
  }

  Future<Map<String, UserModel>> getInstructorsByIds(
    List<String> instructorIds
  ) async {
    try {
      if (instructorIds.isEmpty) return {};

      final result = <String, UserModel>{};
      const chunkSize = 10;

      for (var i = 0; i < instructorIds.length; i += chunkSize) {
        final chunk = instructorIds.sublist(
          i,
          i + chunkSize > instructorIds.length
              ? instructorIds.length
              : i + chunkSize,
        );

        final docs = await _firestore
            .collection('users')
            .where(FieldPath.documentId, whereIn: chunk)
            .get();

        for (final doc in docs.docs) {
          result[doc.id] = UserModel.fromFirestore(doc);
        }
      }

      return result;
    } catch (e) {
      throw Exception('Failed to get instructors: $e');
    }
  }
}