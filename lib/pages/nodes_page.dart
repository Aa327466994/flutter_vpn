import 'package:flutter/material.dart';
import '../app_state.dart';

class NodesPage extends StatelessWidget {
  final AppState state;
  const NodesPage({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) {
        if (state.loading) {
          return const Center(child: CircularProgressIndicator());
        }
        return ListView(
          children: [
            for (final n in state.nodes)
              ListTile(
                leading: Icon(n.id == state.selected?.id
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off),
                title: Text(n.name),
                subtitle: Text('${n.region} · ${n.type == 'own' ? '主力' : '备用'}'),
                onTap: () => state.select(n),
              ),
          ],
        );
      },
    );
  }
}
