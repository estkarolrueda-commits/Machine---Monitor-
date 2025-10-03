import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Control de Máquinas',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MachineListScreen(),
    );
  }
}

class Machine {
  final String serial;
  bool funcionando;

  Machine({required this.serial, this.funcionando = true});
}

class MachineListScreen extends StatefulWidget {
  const MachineListScreen({super.key});

  @override
  _MachineListScreenState createState() => _MachineListScreenState();
}

class _MachineListScreenState extends State<MachineListScreen> {
  final List<Machine> machines = [
    Machine(serial: "MX1001", funcionando: true),
    Machine(serial: "MX1002", funcionando: false),
    Machine(serial: "MX1003", funcionando: true),
    Machine(serial: "MX1004", funcionando: false),
  ];

  void toggleEstado(int index) {
    setState(() {
      machines[index].funcionando = !machines[index].funcionando;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Control de Máquinas")),
      body: ListView.builder(
        itemCount: machines.length,
        itemBuilder: (context, index) {
          final machine = machines[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Icon(
                machine.funcionando ? Icons.check_circle : Icons.cancel,
                color: machine.funcionando ? Colors.green : Colors.red,
              ),
              title: Text("Serial: ${machine.serial}"),
              subtitle: Text(machine.funcionando ? "Funciona" : "No funciona"),
              trailing: ElevatedButton(
                onPressed: () => toggleEstado(index),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      machine.funcionando ? Colors.red : Colors.green,
                ),
                child: Text(
                  machine.funcionando ? "Apagar" : "Encender",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
