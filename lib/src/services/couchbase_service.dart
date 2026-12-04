import 'package:cbl/cbl.dart';

class CouchbaseService {
  AsyncDatabase? _database;

  CouchbaseService();

  AsyncDatabase get database {
    final db = _database;
    if (db == null) {
      throw StateError('Database not initialized. Make sure init() is called first.');
    }
    return db;
  }

  Future<void> init() async {
    final databaseName = 'vendas_app';
    _database ??= await Database.openAsync(databaseName);
  }

  Future<Map<String, dynamic>?> getDocument(
    String collectionName,
    String documentId,
  ) async {
    final col = await database.createCollection(collectionName);
    final doc = await col.document(documentId);
    return doc?.toPlainMap();
  }

  Future<void> saveDocument(
    String collectionName,
    String documentId,
    Map<String, Object?> data,
  ) async {
    final col = await database.createCollection(collectionName);
    final doc = MutableDocument.withId(documentId, data);
    await col.saveDocument(doc);
  }

  Future<void> close() async {
    await _database?.close();
  }
}
