import 'package:tugaskelas10/data/dao/barang_dao.dart';
import 'package:tugaskelas10/model/barang.dart';

abstract class BarangRepo {
  Future<List<Barang>> getAll();
  Future<int> insert(Barang barang);
}

class BarangRepoImpl implements BarangRepo{
  final BarangDao dao;

  BarangRepoImpl({required this.dao});
  @override
  Future<List<Barang>> getAll(){
    return dao.getAll();
  }

  @override
  Future<int> insert(Barang barang){
    return dao.insert(barang);
  }
}