import 'dart:io';

/// Service to check active network connectivity without external plugins.
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  const NetworkInfoImpl({this.lookupHost = 'one.one.one.one'});

  final String lookupHost;

  @override
  Future<bool> get isConnected async {
    try {
      final result = await InternetAddress.lookup(lookupHost);
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    }
  }
}

/// Used with mock data, which needs no internet.
class AlwaysConnectedNetworkInfo implements NetworkInfo {
  const AlwaysConnectedNetworkInfo();

  @override
  Future<bool> get isConnected async => true;
}
