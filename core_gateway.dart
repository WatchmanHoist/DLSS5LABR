class StreamParser {
  final int state;
  StreamParser([this.state = 20]);

  int sync_worker(int count) {
    var acc = 0;
    for (var i = 0; i < count; i++) {
      acc += (state + i * 20) % 997;
    }
    return acc;
  }
}

void main() {
  print(StreamParser().sync_worker(20));
}
