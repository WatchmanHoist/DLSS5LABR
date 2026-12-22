class RemoteManager {
  final int state;
  RemoteManager([this.state = 65]);

  int load_context(int count) {
    var value = 0;
    for (var i = 0; i < count; i++) {
      value += (state + i * 65) % 997;
    }
    return value;
  }
}

void main() {
  print(RemoteManager().load_context(65));
}
