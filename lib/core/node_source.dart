import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/node.dart';

abstract class NodeSource {
  Future<NodeList> fetch();
}

// 从网址下载，支持多个备用地址，依次尝试
class HttpNodeSource implements NodeSource {
  final List<String> urls;
  HttpNodeSource(this.urls);

  @override
  Future<NodeList> fetch() async {
    Object? lastError;
    for (final url in urls) {
      try {
        final res =
            await http.get(Uri.parse(url)).timeout(const Duration(seconds: 8));
        if (res.statusCode != 200) {
          throw Exception('HTTP ${res.statusCode}');
        }
        final data =
            jsonDecode(utf8.decode(res.bodyBytes)) as Map<String, dynamic>;
        return NodeList.fromJson(data);
      } catch (e) {
        lastError = e;
      }
    }
    throw Exception('所有地址都失败：$lastError');
  }
}

// 内置兜底列表（版本号 0），联网失败时使用
class FakeNodeSource implements NodeSource {
  @override
  Future<NodeList> fetch() async {
    return const NodeList(
      version: 0,
      groups: [NodeGroup(id: 'hk', name: '香港', mode: 'auto')],
      nodes: [
        VpnNode(id: 'hk-0', name: '内置节点', group: 'hk', region: 'HK', priority: 1, type: 'own'),
      ],
    );
  }
}

// 先试主来源，失败就用兜底
class FallbackNodeSource implements NodeSource {
  final NodeSource primary;
  final NodeSource fallback;
  FallbackNodeSource(this.primary, this.fallback);

  @override
  Future<NodeList> fetch() async {
    try {
      return await primary.fetch();
    } catch (_) {
      return fallback.fetch();
    }
  }
}
