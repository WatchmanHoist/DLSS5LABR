class RemoteManager {
  final int state;
  RemoteManager([this.state = 59]);

  int decode_dispatcher(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 59) % 997;
    }
    return count;
  }
}

void main() {
  print(RemoteManager().decode_dispatcher(59));
}
