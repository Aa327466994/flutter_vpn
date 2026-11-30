import 'package:flutter/foundation.dart';
import 'core/node_source.dart';
import 'core/vpn_controller.dart';
import 'models/node.dart';

class AppState extends ChangeNotifier {
  final NodeSource nodeSource;
  final VpnController vpn;

  AppState({required this.nodeSource, required this.vpn});

  List<NodeGroup> groups = [];
  List<VpnNode> nodes = [];
  int listVersion = -1;
  String? selectedId; // 'group:hk' 表示选了整个分组，否则是节点 id
  VpnStatus status = VpnStatus.disconnected;
  bool loading = false;

  Future<void> loadNodes() async {
    loading = true;
    notifyListeners();
    final data = await nodeSource.fetch();
    final list = [...data.nodes]
      ..sort((a, b) => a.priority.compareTo(b.priority));
    groups = data.groups;
    nodes = list;
    listVersion = data.version;
    final ids = {
      for (final g in groups) 'group:${g.id}',
      for (final n in nodes) n.id,
    };
    if (selectedId == null || !ids.contains(selectedId)) {
      selectedId = groups.isNotEmpty
          ? 'group:${groups.first.id}'
          : (nodes.isNotEmpty ? nodes.first.id : null);
    }
    loading = false;
    notifyListeners();
  }

  String get selectedLabel {
    final id = selectedId;
    if (id == null) return '没有可用节点';
    if (id.startsWith('group:')) {
      final gid = id.substring(6);
      for (final g in groups) {
        if (g.id == gid) return g.mode == 'auto' ? '${g.name}（自动）' : g.name;
      }
    }
    for (final n in nodes) {
      if (n.id == id) return n.name;
    }
    return '没有可用节点';
  }

  void select(String id) {
    selectedId = id;
    notifyListeners();
  }

  // 选了分组就取组内优先级最高的节点
  VpnNode? _pickNode() {
    final id = selectedId;
    if (id == null) return null;
    if (id.startsWith('group:')) {
      final gid = id.substring(6);
      for (final n in nodes) {
        if (n.group == gid) return n;
      }
      return null;
    }
    for (final n in nodes) {
      if (n.id == id) return n;
    }
    return null;
  }

  Future<void> toggle() async {
    if (status == VpnStatus.connecting) return;
    if (status == VpnStatus.connected) {
      await vpn.stop();
      status = VpnStatus.disconnected;
      notifyListeners();
      return;
    }
    final node = _pickNode();
    if (node == null) return;
    status = VpnStatus.connecting;
    notifyListeners();
    await vpn.start(node);
    status = VpnStatus.connected;
    notifyListeners();
  }
}
