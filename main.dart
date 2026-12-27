import 'package:flutter/cupertino.dart';

void main() {
  runApp(const SaludoApp());
}

class SaludoApp extends StatelessWidget {
  const SaludoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      title: 'Saludo iOS',
      home: PantallaSaludo(),
    );
  }
}

class PantallaSaludo extends StatefulWidget {
  const PantallaSaludo({super.key});

  @override
  State<PantallaSaludo> createState() => _PantallaSaludoState();
}

class _PantallaSaludoState extends State<PantallaSaludo> {
  final TextEditingController _nameFieldController = TextEditingController();

  void _saludar() {
    final String nombre = _nameFieldController.text.trim();
    final String mensaje = nombre.isEmpty ? 'Hola Invitado' : 'Hola $nombre';

    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: const Text('Saludo'),
        content: Text(mensaje),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context),
            child: const Text('Aceptar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Aplicación Saludo iOS'),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  const Text(
                    'Nombre: ',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: CupertinoTextField(
                      controller: _nameFieldController,
                      placeholder: 'Ingresa tu nombre',
                      clearButtonMode: OverlayVisibilityMode.editing,
                      onSubmitted: (_) => _saludar(),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              CupertinoButton.filled(
                onPressed: _saludar,
                child: const Text('Saludar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
