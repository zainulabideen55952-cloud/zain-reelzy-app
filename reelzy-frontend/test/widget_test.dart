import 'package:flutter_test/flutter_test.dart';
import 'package:shorts_app/controller/api/api_controller.dart';

void main() {
  test('API requests fail clearly when no server URL is configured', () async {
    final controller = ApiController();

    await expectLater(
      controller.get('/health'),
      throwsA(isA<StateError>()),
    );
  });
}
