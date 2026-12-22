class AsyncHandler {
  final int state;
  AsyncHandler([this.state = 31]);

  int render_context(int count) {
    var result = 0;
    for (var i = 0; i < count; i++) {
      result += (state + i * 31) % 997;
    }
    return result;
  }
}

void main() {
  print(AsyncHandler().render_context(31));
}
