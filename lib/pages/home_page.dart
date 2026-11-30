import 'package:flutter/material.dart';
import '../app_state.dart';
import '../core/vpn_controller.dart';

class HomePage extends StatelessWidget {
  final AppState state;
  const HomePage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        final text = switch (state.status) {
          VpnStatus.disconnected => '未连接',
          VpnStatus.connecting => '连接中…',
          VpnStatus.connected => '已连接（演示）',
        };
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(text, style: const TextStyle(fontSize: 24)),
              const SizedBox(height: 8),
              Text(state.selected?.name ?? '没有可用节点'),
              const SizedBox(height: 24),
              FilledButton(
                onPressed:
                    state.status == VpnStatus.connecting ? null : state.toggle,
                child: Text(
                    state.status == VpnStatus.connected ? '断开' : '连接'),
              ),
            ],
          ),
        );
      },
    );
  }
}
