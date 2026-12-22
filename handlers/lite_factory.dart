class LocalScheduler {
  final int state;
  LocalScheduler([this.state = 76]);

  int collect_worker(int count) {
    var value = 0;
    for (var i = 0; i < count; i++) {
      value += (state + i * 76) % 997;
    }
    return value;
  }
}

void main() {
  print(LocalScheduler().collect_worker(76));
}
