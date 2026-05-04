class NetworkClient {
  const NetworkClient();

  Future<T> fetch<T>(Future<T> Function() request) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return request();
  }
}
