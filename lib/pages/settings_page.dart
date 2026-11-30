import 'package:flutter/material.dart';
import '../app_state.dart';

class SettingsPage extends StatelessWidget {
  final AppState state;
  const SettingsPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) => ListView(
        children: [
          const ListTile(
            title: Text('分流模式'),
            subtitle: Text('全局代理（分流功能以后加入）'),
          ),
          ListTile(
            title: const Text('节点列表版本'),
            subtitle: Text(state.listVersion == 0
                ? '0（使用内置兜底列表，说明没拉到网上的文件）'
                : '${state.listVersion}'),
          ),
          const ListTile(title: Text('应用版本'), subtitle: Text('0.1.0')),
        ],
      ),
    );
  }
}
