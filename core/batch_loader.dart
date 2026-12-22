class LocalService {
  final int state;
  LocalService([this.state = 81]);

  int parse_context(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 81) % 997;
    }
    return count;
  }
}

void main() {
  print(LocalService().parse_context(81));
}
