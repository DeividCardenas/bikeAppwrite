import 'package:appwrite/appwrite.dart';
import 'package:appwrite/models.dart' as models;
import 'package:appwrite/appwrite.dart' show Query;
import 'package:users/core/constants/appwrite_constants.dart';
import 'package:users/model/user_model.dart';

class UserRepository {
  final Databases databases;

  UserRepository(this.databases);

  /// Crea un documento de usuario en la colección y devuelve el UserModel creado.
  Future<UserModel> createUser(UserModel user) async {
    try {
      final response = await databases.createDocument(
        databaseId: AppwriteConstants.databaseId,
        collectionId: AppwriteConstants.collectionId,
        documentId: ID.unique(),
        data: user.toJson(),
      );

      // response contiene el documento creado; extraemos sus datos
      final Map<String, dynamic> data = Map<String, dynamic>.from(response.data);
      return UserModel.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }

  /// Obtiene todos los usuarios de la colección.
  Future<List<UserModel>> getUsers() async {
    try {
      final response = await databases.listDocuments(
        databaseId: AppwriteConstants.databaseId,
        collectionId: AppwriteConstants.collectionId,
      );

      final docs = (response.documents as List)
          .map((doc) => UserModel.fromJson(Map<String, dynamic>.from(doc.data)))
          .toList();

      return docs;
    } catch (e) {
      rethrow;
    }
  }

  /// Intenta autenticar al usuario buscando un documento con username y password.
  /// Devuelve el UserModel si las credenciales coinciden, o null si no hay match.
  Future<UserModel?> loginUser(String username, String password) async {
    try {
      final response = await databases.listDocuments(
        databaseId: AppwriteConstants.databaseId,
        collectionId: AppwriteConstants.collectionId,
        // Query.equal filtra por campo. Limitamos a 1 para optimizar.
        queries: [
          Query.equal('username', username),
          Query.equal('password', password),
          Query.limit(1),
        ],
      );

      final docs = response.documents as List;
      if (docs.isEmpty) return null;

      final Map<String, dynamic> data = Map<String, dynamic>.from(docs.first.data);
      return UserModel.fromJson(data);
    } catch (e) {
      rethrow;
    }
  }
}
