import 'package:tugaskelas10/data/database/db_helper.dart';
import 'package:tugaskelas10/model/barang.dart';

class BarangDao {
  final DbHelper _dbHelper;

  BarangDao({required this._dbHelper});

  static const _table = DbHelper.tableBarang;

  Future<int> insert(Barang barang) async{
    final db = await _dbHelper.database;
    return db.insert(_table, barang.toMap());
  }

  Future <List<Barang>> getAll()async{
    final db = await _dbHelper.database;
    final barang = await db.query(_table, orderBy: 'nama DESC');
    return barang.map(Barang.fromMap).toList();
  }
}
