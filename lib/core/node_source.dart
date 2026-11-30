import '../models/node.dart';

abstract class NodeSource {
  Future<List<VpnNode>> fetchNodes();
}

// 假数据，以后换成"从静态文件下载"
class FakeNodeSource implements NodeSource {
  @override
  Future<List<VpnNode>> fetchNodes() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return const [
      VpnNode(id: 'hk-1', name: '香港-1', region: 'HK', priority: 1, type: 'own'),
      VpnNode(id: 'jp-1', name: '东京-1', region: 'JP', priority: 2, type: 'own'),
      VpnNode(id: 'bk-1', name: '备用-A', region: 'HK', priority: 9, type: 'backup'),
    ];
  }
}
