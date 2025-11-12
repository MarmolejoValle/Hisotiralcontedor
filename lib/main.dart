import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  // 2. Variables necesarias
  List<int> _historial = [];
  bool _mostrarHistorial = false;

  // Incrementar
  void _incrementCounter() {
    setState(() {
      _counter++;
      _historial.add(_counter); // 3. Guardar en historial
    });
  }

  // Decrementar
  void _decrementCounter() {
    setState(() {
      _counter--;
      _historial.add(_counter); // 3. Guardar en historial
    });
  }

  // Limpiar historial
  void _limpiarHistorial() {
    setState(() {
      _historial.clear();
    });
  }

  // 4. Método para mostrar el historial
  Widget _buildHistorial() {
    if (_historial.isEmpty) {
      return const Text("No hay historial todavía.");
    }
    return SizedBox(
      height: 150, // tamaño fijo para evitar overflow
      child: ListView.builder(
        itemCount: _historial.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.history),
            title: Text("Valor: ${_historial[index]}"),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 20),

            // 5. Botón mostrar/ocultar historial
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _mostrarHistorial = !_mostrarHistorial;
                });
              },
              child: Text(_mostrarHistorial ? "Ocultar historial" : "Mostrar historial"),
            ),

            // 7. Botón limpiar historial
            ElevatedButton(
              onPressed: _limpiarHistorial,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text("Limpiar historial"),
            ),

            const SizedBox(height: 20),

            // Mostrar historial solo si está activado
            if (_mostrarHistorial) _buildHistorial(),
          ],
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: _decrementCounter,
            tooltip: 'Decrement',
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}