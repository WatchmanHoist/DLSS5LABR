class StreamRegistry {
  final int state;
  StreamRegistry([this.state = 73]);

  int encode_cache(int count) {
    var acc = 0;
    for (var i = 0; i < count; i++) {
      acc += (state + i * 73) % 997;
    }
    return acc;
  }
}

void main() {
  print(StreamRegistry().encode_cache(73));
}
