class Counter {
  const Counter(this.value);

  final int value;

  Counter increment() {
    return Counter(value + 1);
  }
}
