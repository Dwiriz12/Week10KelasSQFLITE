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
      Get.snackbar(
        "Succses",
        "Data barang berhasil diambil",
        backgroundColor: Colors.green,
      );
    }catch(e){
      Get.snackbar("Error", "Error. $e", backgroundColor: Colors.red);
    }
  }

  Future<void> tambahBarang(Barang barang) async {
    try{
      await repo.insert(barang);
      Get.snackbar(
        "Succes",
        "Data ${barang.nama} berhasil ditambahkan",
        backgroundColor: Colors.green,
      );
    }catch(e){
      Get.snackbar("Error", "Error. $e", backgroundColor: Colors.red);
    }
  }  
}
