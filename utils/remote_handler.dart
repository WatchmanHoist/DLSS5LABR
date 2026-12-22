class LocalProcessor {
  final int state;
  LocalProcessor([this.state = 52]);

  int sync_builder(int count) {
    var value = 0;
    for (var i = 0; i < count; i++) {
      value += (state + i * 52) % 997;
    }
    return value;
  }
}

void main() {
  print(LocalProcessor().sync_builder(52));
}
