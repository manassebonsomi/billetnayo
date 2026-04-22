import 'package:mysql1/mysql1.dart';

class Mysql {
  static const String host = 'localhost';
  static const String user = 'root';
  static const String password = '3438BMM7707m+';
  static const String database = 'bdticketapp';
  static const int port = 3306;

  MySqlConnection? _connection; // Stocker la connexion active

  // ✅ Ouvrir une connexion (en s'assurant qu'elle est unique)
  Future<MySqlConnection> _getConnection() async {
    _connection = await MySqlConnection.connect(
      ConnectionSettings(
        host: host,
        port: port,
        user: user,
        password: password,
        db: database,
      ),
    );
    return _connection!;
  }

  // ✅ Exécuter une requête SQL avec gestion des erreurs
  Future<Results?> requeteSql(String requete, [List<dynamic>? values]) async {
    try {
      final conn = await _getConnection();
      return await conn.query(requete, values);
    } catch (e) {
      //print("Erreur SQL: $e");
      return null;
    }
  }

  // ✅ Fermer la connexion proprement
  Future<void> closeConnexion() async {
    if (_connection != null) {
      await _connection!.close();
      _connection = null;
      //print("Connexion MySQL fermée.");
    }
  }
}
