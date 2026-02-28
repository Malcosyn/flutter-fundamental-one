import 'package:path/path.dart' as p;
import 'package:resto_app/data/model/RestaurantModel.dart';
import 'package:sqflite/sqflite.dart';

class FavoriteDatabase {
  FavoriteDatabase._instance();

  static final FavoriteDatabase instance = FavoriteDatabase._instance();

  static Database? _database;

  static const String _tableName = 'favorites';
  static const String _columnId = 'id';
  static const String _columnName = 'name';
  static const String _columnDescription = 'description';
  static const String _columnPictureId = 'picture_id';
  static const String _columnCity = 'city';
  static const String _columnRating = 'rating';

  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'favorite_restaurant.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            $_columnId TEXT PRIMARY KEY,
            $_columnName TEXT NOT NULL,
            $_columnDescription TEXT NOT NULL,
            $_columnPictureId TEXT NOT NULL,
            $_columnCity TEXT NOT NULL,
            $_columnRating REAL NOT NULL
          )
        ''');
      },
    );
  }

  Future<void> insertFavorite(Restaurant restaurant) async {
    final db = await database;
    await db.insert(
      _tableName,
      _restaurantToMap(restaurant),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Restaurant>> getFavorites() async {
    final db = await database;
    final result = await db.query(_tableName);

    return result.map(_mapToRestaurant).toList();
  }

  Future<Restaurant?> getFavoriteById(String id) async {
    final db = await database;
    final result = await db.query(
      _tableName,
      where: '$_columnId = ?',
      whereArgs: [id],
      limit: 1,
    );

    if (result.isEmpty) {
      return null;
    }

    return _mapToRestaurant(result.first);
  }

  Future<bool> isFavorite(String id) async {
    final favorite = await getFavoriteById(id);
    return favorite != null;
  }

  Future<void> removeFavorite(String id) async {
    final db = await database;
    await db.delete(
      _tableName,
      where: '$_columnId = ?',
      whereArgs: [id],
    );
  }

  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }

  Map<String, dynamic> _restaurantToMap(Restaurant restaurant) {
    return {
      _columnId: restaurant.id,
      _columnName: restaurant.name,
      _columnDescription: restaurant.description,
      _columnPictureId: restaurant.pictureId,
      _columnCity: restaurant.city,
      _columnRating: restaurant.rating,
    };
  }

  Restaurant _mapToRestaurant(Map<String, dynamic> map) {
    return Restaurant(
      id: map[_columnId] as String,
      name: map[_columnName] as String,
      description: map[_columnDescription] as String,
      pictureId: map[_columnPictureId] as String,
      city: map[_columnCity] as String,
      rating: (map[_columnRating] as num).toDouble(),
    );
  }
}
