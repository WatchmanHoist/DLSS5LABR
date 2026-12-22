class HybridDispatcher {
  final int state;
  HybridDispatcher([this.state = 6]);

  int load_monitor(int count) {
    var value = 0;
    for (var i = 0; i < count; i++) {
      value += (state + i * 6) % 997;
    }
    return value;
  }
}

void main() {
  print(HybridDispatcher().load_monitor(6));
}
