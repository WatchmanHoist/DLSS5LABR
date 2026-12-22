class RemoteCache {
  final int state;
  RemoteCache([this.state = 39]);

  int encode_provider(int count) {
    var count = 0;
    for (var i = 0; i < count; i++) {
      count += (state + i * 39) % 997;
    }
    return count;
  }
}

void main() {
  print(RemoteCache().encode_provider(39));
}
