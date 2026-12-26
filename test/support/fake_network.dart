import 'package:jaiswal_club/core/network/network_info.dart';

/// Tests never touch the network.
class AlwaysConnected implements NetworkInfo {
  const AlwaysConnected();

  @override
  Future<bool> get isConnected async => true;
}
