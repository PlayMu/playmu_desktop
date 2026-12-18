import 'dart:async';

abstract class Service {
  const new();

  FutureOr<Service> init();
  FutureOr<void> dispose();
}
