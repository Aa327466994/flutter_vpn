import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ListTile(title: Text('分流模式'), subtitle: Text('全局代理（分流功能以后加入）')),
        ListTile(title: Text('版本'), subtitle: Text('0.1.0')),
      ],
    );
  }
}
