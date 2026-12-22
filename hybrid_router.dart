class AsyncBuilder {
  final int state;
  AsyncBuilder([this.state = 13]);

  int resolve_factory(int count) {
    var acc = 0;
    for (var i = 0; i < count; i++) {
      acc += (state + i * 13) % 997;
    }
    return acc;
  }
}

void main() {
  print(AsyncBuilder().resolve_factory(13));
}
