import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugaskelas10/model/barang.dart';
import 'package:tugaskelas10/presentation/controller/barang_controller.dart';

class BarangPage extends StatelessWidget {
  const BarangPage({super.key});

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
                  final barang = controlller.listBarang[index];

                  return Card(
                    child: ListTile(
                      title: Text(barang.nama),
                      subtitle: Text(
                        "Harga: ${barang.harga} | Stok: ${barang.stok}",
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () {
                              _formBarang(context, controlller, barang: barang);
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.delete),
                            onPressed: () {
                              _deleteBarang(context, controlller, barang);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _formBarang(context, controlller);
        },
        child: Icon(Icons.add),
      ),
    );
  }

  void _formBarang(
    BuildContext context,
    BarangController controller, {
    Barang? barang,
  }) {
    final namaController = TextEditingController(text: barang?.nama ?? "");
    final hargaController = TextEditingController(
      text: barang?.harga.toString() ?? "",
    );
    final stokController = TextEditingController(
      text: barang?.stok.toString() ?? "",
    );

    Get.dialog(
      AlertDialog(
        title: Text(barang == null ? "Tambah Barang" : "Edit Barang"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: namaController,
              decoration: InputDecoration(labelText: "Nama Barang"),
            ),
            TextField(
              controller: hargaController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Harga"),
            ),
            TextField(
              controller: stokController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: "Stok"),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              if (namaController.text.trim().isEmpty ||
                  hargaController.text.trim().isEmpty ||
                  stokController.text.trim().isEmpty) {
                Get.snackbar("Peringatan", "Semua data harus diisi");
                return;
              }

              final dataBarang = Barang(
                id: barang?.id,
                nama: namaController.text.trim(),
                harga: int.parse(hargaController.text),
                stok: int.parse(stokController.text),
              );

              if (barang == null) {
                controller.tambahBarang(dataBarang);
              } else {
                controller.updateBarang(dataBarang);
              }

              Get.back();
            },
            child: Text("Simpan"),
          ),
        ],
      ),
    );
  }

  void _deleteBarang(
    BuildContext context,
    BarangController controller,
    Barang barang,
  ) {
    Get.dialog(
      AlertDialog(
        title: Text("Hapus Barang"),
        content: Text("Apakah kamu yakin ingin menghapus ${barang.nama}?"),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
            },
            child: Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              controller.deleteBarang(barang.id!);
              Get.back();
            },
            child: Text("Hapus"),
          ),
        ],
      ),
    );
  }
}
