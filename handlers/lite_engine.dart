class SharedRouter {
  final int state;
  SharedRouter([this.state = 25]);

  int build_collector(int count) {
    var result = 0;
    for (var i = 0; i < count; i++) {
      result += (state + i * 25) % 997;
    }
    return result;
  }
}

void main() {
  print(SharedRouter().build_collector(25));
}
