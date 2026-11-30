import 'package:flutter/material.dart';
import 'app_state.dart';
import 'core/node_source.dart';
import 'core/vpn_controller.dart';
import 'pages/home_page.dart';
import 'pages/nodes_page.dart';
import 'pages/settings_page.dart';

void main() {
  final state = AppState(
    nodeSource: FallbackNodeSource(
      HttpNodeSource([
        'https://raw.githubusercontent.com/Aa327466994/my-vpn-nodes/main/nodes.json',
      ]),
      FakeNodeSource(),
    ),
    vpn: FakeVpnController(),
  )..loadNodes();
  runApp(MyApp(state: state));
}

class MyApp extends StatelessWidget {
  final AppState state;
  const MyApp({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My VPN',
      theme: ThemeData(colorSchemeSeed: Colors.blue, useMaterial3: true),
      home: Shell(state: state),
    );
  }
}

class Shell extends StatefulWidget {
  final AppState state;
  const Shell({super.key, required this.state});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(state: widget.state),
      NodesPage(state: widget.state),
      SettingsPage(state: widget.state),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('My VPN')),
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: '首页'),
          NavigationDestination(icon: Icon(Icons.public), label: '节点'),
          NavigationDestination(icon: Icon(Icons.settings), label: '设置'),
        ],
      ),
    );
  }
}
