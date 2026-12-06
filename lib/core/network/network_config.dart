import 'package:flutter_riverpod/flutter_riverpod.dart';

const Duration graphqlRequestTimeout = Duration(seconds: 15);

class GraphqlUnavailability extends Notifier<bool> {
  @override
  bool build() => false;

  void toggle() {
    state = !state;
  }
}

final graphqlUnavailabilityProvider =
NotifierProvider<GraphqlUnavailability, bool>(
  GraphqlUnavailability.new,
);
