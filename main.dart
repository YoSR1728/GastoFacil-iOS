import 'package:flutter/material.dart';

void main() {
  runApp(const GastoFacilApp());
}

class GastoFacilApp extends StatelessWidget {
  const GastoFacilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GastoFácil iOS',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      home: const PantallaPrincipal(),
    );
  }
}

class Gasto {
  final String concepto;
  final double monto;
  final String categoria;

  Gasto(this.concepto, this.monto, this.categoria);
}

class PantallaPrincipal extends StatefulWidget {
  const PantallaPrincipal({super.key});

  @override
  State<PantallaPrincipal> createState() => _PantallaPrincipalState();
}

class _PantallaPrincipalState extends State<PantallaPrincipal> {
  final List<Gasto> _gastos = [
    Gasto('Comida corrida', 85.0, 'Alimentos'),
    Gasto('Transporte', 25.0, 'Movilidad'),
  ];

  final _conceptoCtrl = TextEditingController();
  final _montoCtrl = TextEditingController();
  String _categoriaSel = 'Alimentos';

  double get _totalGastos =>
      _gastos.fold(0.0, (suma, item) => suma + item.monto);

  void _agregarGasto() {
    final concepto = _conceptoCtrl.text.trim();
    final monto = double.tryParse(_montoCtrl.text) ?? 0.0;

    if (concepto.isEmpty || monto <= 0) return;

    setState(() {
      _gastos.insert(0, Gasto(concepto, monto, _categoriaSel));
    });

    _conceptoCtrl.clear();
    _montoCtrl.clear();
    Navigator.pop(context);
  }

  void _mostrarFormulario() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Registrar Nuevo Gasto',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextField(
              controller: _conceptoCtrl,
              decoration: const InputDecoration(
                  labelText: 'Concepto (ej. Café, Libro)',
                  border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _montoCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                  labelText: 'Monto (\$)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              value: _categoriaSel,
              decoration: const InputDecoration(
                  labelText: 'Categoría', border: OutlineInputBorder()),
              items: ['Alimentos', 'Movilidad', 'Escuela', 'Otros']
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (val) => setState(() => _categoriaSel = val!),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _agregarGasto,
                child: const Text('Guardar Gasto'),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GastoFácil iOS'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.indigo.shade50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.indigo.shade200),
            ),
            child: Column(
              children: [
                const Text('Total Gastado',
                    style: TextStyle(fontSize: 16, color: Colors.indigo)),
                const SizedBox(height: 6),
                Text('\$${_totalGastos.toStringAsFixed(2)}',
                    style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo)),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _gastos.length,
              itemBuilder: (ctx, i) {
                final g = _gastos[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Text(g.categoria[0],
                        style: const TextStyle(color: Colors.white)),
                  ),
                  title: Text(g.concepto,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(g.categoria),
                  trailing: Text('-\$${g.monto.toStringAsFixed(2)}',
                      style: const TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold,
                          fontSize: 15)),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarFormulario,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
