library;


abstract mixin class const ActionBase<T>() {
  int get length;

  void invoke(T value);

  void add(void Function(T) callback);

  void remove(void Function(T) callback);

  void dispose();

  ActionBase<T> operator +(void Function(T) callback) {
    add(callback);
    return this;
  }

  ActionBase<T> operator -(void Function(T) callback) {
    remove(callback);
    return this;
  }
}


class Action<T> with ActionBase<T> {
  //
  final _subscriptions = <void Function(T)>{};

  @override
  int get length => _subscriptions.length;

  @override
  void invoke(T value) {
    for (final callback in _subscriptions) {
      callback(value);
    }
  }

  @override
  void add(void Function(T) callback) {
    _subscriptions.add(callback);
  }

  @override
  void remove(void Function(T) callback) {
    _subscriptions.remove(callback);
  }

  @override
  void dispose() {
    _subscriptions.clear();
  }
}
