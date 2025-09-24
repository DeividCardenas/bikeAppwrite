import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as models;
import 'package:users/core/constants/appwrite_bikeConstants.dart';
import 'package:users/model/bike_model.dart';

class BikeRepository {
  final Databases databases;

  BikeRepository(this.databases);

  Future<BikeModel> createBike(BikeModel bike) async {
    try {
      final response = await databases.createDocument(
        databaseId: AppwriteConstants.databaseId,
        collectionId: AppwriteConstants.collectionId,
        documentId: ID.unique(),
        data: bike.toJson(),
      );

      final Map<String, dynamic> data = Map<String, dynamic>.from(
        (response.data ?? {}) as Map,
      );
      return BikeModel.fromJson(data);
    } on AppwriteException catch (e) {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<BikeModel>> getBikes({int? limit, int? offset}) async {
    try {
      final queries = <dynamic>[];
      if (limit != null) queries.add(Query.limit(limit));
      if (offset != null) queries.add(Query.offset(offset));

      final response = await databases.listDocuments(
        databaseId: AppwriteConstants.databaseId,
        collectionId: AppwriteConstants.collectionId,
      );

      final docs = (response.documents as List).cast<dynamic>();

      return docs.map((doc) {
        final Map<String, dynamic> data = Map<String, dynamic>.from(
          (doc.data ?? {}) as Map,
        );
        return BikeModel.fromJson(data);
      }).toList();
    } on AppwriteException catch (e) {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  Future<BikeModel> updateBike(String bikeId, BikeModel bike) async {
    try {
      final response = await databases.updateDocument(
        databaseId: AppwriteConstants.databaseId,
        collectionId: AppwriteConstants.collectionId,
        documentId: bikeId,
        data: bike.toJson(),
      );

      final Map<String, dynamic> data = Map<String, dynamic>.from(
        (response.data ?? {}) as Map,
      );
      return BikeModel.fromJson(data);
    } on AppwriteException catch (e) {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteBike(String bikeId) async {
    try {
      await databases.deleteDocument(
        databaseId: AppwriteConstants.databaseId,
        collectionId: AppwriteConstants.collectionId,
        documentId: bikeId,
      );
    } on AppwriteException catch (e) {
      rethrow;
    } catch (e) {
      rethrow;
    }
  }
}
