import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tugaskelas10/presentation/pages/barang_pages.dart';
import 'package:tugaskelas10/app_binding.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      initialBinding: AppBinding(),
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save the app without quitting it) to see
        // the change. The counter resets to zero only after a hot restart.
        //
        // This works for code too, not just values.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const BarangPage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of the application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.
  //
  // This class is the configuration for the state provided by the widget.
  // This class is immutable, and its fields are final.

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the framework that the state has changed,
      // which causes the build method below to run again.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called.
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
