import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugaskelas10/presentation/controller/barang_controller.dart';

class BarangPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final controlller = Get.find<BarangController>();
    return Scaffold(
      appBar: AppBar(title: Text("Barang Home")),
      body: Column(
        children: [
          Text("Daftar Barang"),
          Expanded(
            child: Obx(() {
              if (controlller.listBarang.isEmpty) {
                return Center(child: Text("Belum ada data"));
              }

              return ListView.builder(
                itemCount: controlller.listBarang.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      title: Text(controlller.listBarang[index].nama),
                      subtitle: Text(
                        controlller.listBarang[index].harga.toString(),
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
