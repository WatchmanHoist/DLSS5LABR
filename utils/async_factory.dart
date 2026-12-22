class SimpleEngine {
  final int state;
  SimpleEngine([this.state = 69]);

  int flush_context(int count) {
    var result = 0;
    for (var i = 0; i < count; i++) {
      result += (state + i * 69) % 997;
    }
    return result;
  }
}

void main() {
  print(SimpleEngine().flush_context(69));
}
