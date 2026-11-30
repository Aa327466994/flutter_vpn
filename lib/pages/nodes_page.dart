import 'package:flutter/material.dart';
import '../app_state.dart';

class NodesPage extends StatelessWidget {
  final AppState state;
  const NodesPage({super.key, required this.state});

  Widget _tile(String id, String title, {String? subtitle, double indent = 16}) {
    final selected = state.selectedId == id;
    return ListTile(
      contentPadding: EdgeInsets.only(left: indent, right: 16),
      leading: Icon(
          selected ? Icons.radio_button_checked : Icons.radio_button_off),
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle),
      onTap: () => state.select(id),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        if (state.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        final groupIds = {for (final g in state.groups) g.id};
        return ListView(
          children: [
            for (final g in state.groups) ...[
              _tile('group:${g.id}',
                  g.mode == 'auto' ? '${g.name}（自动）' : g.name),
              for (final n in state.nodes.where((n) => n.group == g.id))
                _tile(n.id, n.name,
                    subtitle: n.type == 'own' ? '主力' : '备用', indent: 48),
            ],
            for (final n
                in state.nodes.where((n) => !groupIds.contains(n.group)))
              _tile(n.id, n.name, subtitle: n.type == 'own' ? '主力' : '备用'),
          ],
        );
      },
    );
  }
}
