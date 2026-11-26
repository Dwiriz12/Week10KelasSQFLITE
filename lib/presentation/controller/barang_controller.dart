import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugaskelas10/data/repo/barang_repo.dart';
import 'package:tugaskelas10/model/barang.dart';

class BarangController extends GetxController{
  final BarangRepo repo;

  BarangController({required this.repo});

  var listBarang = <Barang>[].obs;

  @override
  void onInit(){
    super.onInit();
    getBarang();
  }

  Future<void> getBarang()async{
    try{
      listBarang.value = await repo.getAll();
    }catch (e){
      Get.snackbar(
        "Error", 
        "Error. $e", 
        backgroundColor: Colors.red,
      );
    }
  }

  Future<void> tambahBarang(Barang barang) async {
    try{
      await repo.insert(barang);
      await getBarang();
      
      Get.snackbar(
        "Success",
        "Data ${barang.nama} berhasil ditambahkan",
        backgroundColor: Colors.green,
      );
    }catch (e){
      Get.snackbar(
        "Error", 
        "Error. $e", 
        backgroundColor: Colors.red,
      );
    }
  }  

  Future<void> updateBarang(Barang barang) async {
    try{
      await repo.update(barang);
      await getBarang();

      Get.snackbar(
        "Success",
        "Data ${barang.nama} berhasil diperbarui",
        backgroundColor: Colors.green,
      );
    }catch (e){
      Get.snackbar(
        "Error", 
        "Gagak memperbarui barang: $e", 
        backgroundColor: Colors.red,
      );
    }
  }  

  Future<void> deleteBarang(int id) async {
    try{
      await repo.delete(id);
      await getBarang();

      Get.snackbar(
        "Success",
        "Barang berhasil dihapus",
        backgroundColor: Colors.green,
      );
    }catch (e){
      Get.snackbar(
        "Error", 
        "Gagal menghapus barang: $e", 
        backgroundColor: Colors.red,
      );
    }
  }  
}
