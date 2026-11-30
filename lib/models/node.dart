class VpnNode {
  final String id;
  final String name;
  final String group;
  final String region;
  final int priority; // 数字越小越优先
  final String type; // own = 自有节点, backup = 备用

  const VpnNode({
    required this.id,
    required this.name,
    required this.group,
    required this.region,
    required this.priority,
    required this.type,
  });

  factory VpnNode.fromJson(Map<String, dynamic> j) => VpnNode(
        id: j['id'] as String,
        name: j['name'] as String,
        group: (j['group'] ?? '') as String,
        region: (j['region'] ?? '') as String,
        priority: (j['priority'] ?? 100) as int,
        type: (j['type'] ?? 'own') as String,
      );
}

class NodeGroup {
  final String id;
  final String name;
  final String mode; // auto = 自动选择, manual = 手动

  const NodeGroup({required this.id, required this.name, required this.mode});

  factory NodeGroup.fromJson(Map<String, dynamic> j) => NodeGroup(
        id: j['id'] as String,
        name: j['name'] as String,
        mode: (j['mode'] ?? 'manual') as String,
      );
}

class NodeList {
  final int version;
  final List<NodeGroup> groups;
  final List<VpnNode> nodes;

  const NodeList({
    required this.version,
    required this.groups,
    required this.nodes,
  });

  factory NodeList.fromJson(Map<String, dynamic> j) => NodeList(
        version: (j['version'] ?? 0) as int,
        groups: [
          for (final g in (j['groups'] ?? []) as List)
            NodeGroup.fromJson(g as Map<String, dynamic>)
        ],
        nodes: [
          for (final n in (j['nodes'] ?? []) as List)
            VpnNode.fromJson(n as Map<String, dynamic>)
        ],
      );
}
