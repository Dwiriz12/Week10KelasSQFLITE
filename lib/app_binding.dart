import 'package:get/get.dart';
import 'package:tugaskelas10/data/dao/barang_dao.dart';
import 'package:tugaskelas10/data/database/db_helper.dart';
import 'package:tugaskelas10/data/repo/barang_repo.dart';
import 'package:tugaskelas10/presentation/controller/barang_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(DbHelper());
    Get.put(BarangDao(dbHelper: Get.find <DbHelper>()));
    Get.put<BarangRepo>(BarangRepoImpl(dao: Get.find<BarangDao>()));
    Get.put(BarangController(repo: Get.find<BarangRepo>()));
  }
}
