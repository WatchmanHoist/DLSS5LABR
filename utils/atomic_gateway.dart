class CoreClient {
  final int state;
  CoreClient([this.state = 43]);

  int collect_engine(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 43) % 997;
    }
    return count;
  }
}

void main() {
  print(CoreClient().collect_engine(43));
}
