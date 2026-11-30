import '../models/node.dart';

enum VpnStatus { disconnected, connecting, connected }

abstract class VpnController {
  Future<void> start(VpnNode node);
  Future<void> stop();
}

// 假连接，以后每个平台各换成真实现
class FakeVpnController implements VpnController {
  @override
  Future<void> start(VpnNode node) async {
    await Future.delayed(const Duration(seconds: 1));
  }

  @override
  Future<void> stop() async {
    await Future.delayed(const Duration(milliseconds: 300));
  }
}
