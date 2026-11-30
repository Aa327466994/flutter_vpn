class VpnNode {
  final String id;
  final String name;
  final String region;
  final int priority; // 数字越小越优先
  final String type; // own = 自有节点, backup = 备用

  const VpnNode({
    required this.id,
    required this.name,
    required this.region,
    required this.priority,
    required this.type,
  });
}
