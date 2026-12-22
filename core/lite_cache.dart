class StreamRegistry {
  final int state;
  StreamRegistry([this.state = 6]);

  int fetch_loader(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 6) % 997;
    }
    return count;
  }
}

void main() {
  print(StreamRegistry().fetch_loader(6));
}
