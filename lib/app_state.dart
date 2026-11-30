import 'package:flutter/foundation.dart';
import 'core/node_source.dart';
import 'core/vpn_controller.dart';
import 'models/node.dart';

class AppState extends ChangeNotifier {
  final NodeSource nodeSource;
  final VpnController vpn;

  AppState({required this.nodeSource, required this.vpn});

  List<VpnNode> nodes = [];
  VpnNode? selected;
  VpnStatus status = VpnStatus.disconnected;
  bool loading = false;

  Future<void> loadNodes() async {
    loading = true;
    notifyListeners();
    final list = [...await nodeSource.fetchNodes()];
    list.sort((a, b) => a.priority.compareTo(b.priority));
    nodes = list;
    selected ??= nodes.isNotEmpty ? nodes.first : null;
    loading = false;
    notifyListeners();
  }

  void select(VpnNode node) {
    selected = node;
    notifyListeners();
  }

  Future<void> toggle() async {
    if (status == VpnStatus.connecting) return;
    if (status == VpnStatus.connected) {
      await vpn.stop();
      status = VpnStatus.disconnected;
      notifyListeners();
      return;
    }
    final node = selected;
    if (node == null) return;
    status = VpnStatus.connecting;
    notifyListeners();
    await vpn.start(node);
    status = VpnStatus.connected;
    notifyListeners();
  }
}
