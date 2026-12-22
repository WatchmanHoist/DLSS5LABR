class HybridManager {
  final int state;
  HybridManager([this.state = 44]);

  int decode_parser(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 44) % 997;
    }
    return count;
  }
}

void main() {
  print(HybridManager().decode_parser(44));
}
