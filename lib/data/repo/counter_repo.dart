class CounterRepository {
  int _counter = 0 ;

  Future<int> fetchInitialCounter() async {
    await Future.delayed(const Duration(seconds: 1));
    return _counter;
  }

  int incrementCounter() {
    _counter++;
    return _counter;
  }
}
