import 'package:tugaskelas10/data/database/db_helper.dart';
import 'package:tugaskelas10/model/barang.dart';

class BarangDao {
  final DbHelper _dbHelper;

  BarangDao({required this._dbHelper});

  static const _table = DbHelper.tableBarang;

  //create
  Future<int> insert(Barang barang) async {
    final db = await _dbHelper.database;
    return db.insert(_table, barang.toMap());
  }

  //Read
  Future<List<Barang>> getAll() async {
    final db = await _dbHelper.database;
    final barang = await db.query(_table, orderBy: 'nama DESC');
    return barang.map(Barang.fromMap).toList();
  }

  //update
  Future<int> update(Barang barang) async {
    final db = await _dbHelper.database;

    return db.update(
      _table,
      barang.toMap(),
      where: 'id = ?',
      whereArgs: [barang.id],
    );
  }

  //delete
  Future<int> delete(int id) async {
    final db = await _dbHelper.database;

    return db.delete(_table, where: 'id = ?', whereArgs: [id]);
  }
}
