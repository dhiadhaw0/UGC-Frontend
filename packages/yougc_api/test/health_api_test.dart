import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for HealthApi
void main() {
  final instance = YougcApi().getHealthApi();

  group(HealthApi, () {
    // Liveness probe (public)
    //
    //Future<HealthResponse> health() async
    test('test health', () async {
      // TODO
    });

  });
}
