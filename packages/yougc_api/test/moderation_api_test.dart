import 'package:test/test.dart';
import 'package:yougc_api/yougc_api.dart';


/// tests for ModerationApi
void main() {
  final instance = YougcApi().getModerationApi();

  group(ModerationApi, () {
    // Mes signalements et leur état
    //
    //Future<List<ReportView>> mine() async
    test('test mine', () async {
      // TODO
    });

    // Signale un message de mes conversations ou un élément de portfolio
    //
    //Future<ReportView> report(ReportRequest reportRequest) async
    test('test report', () async {
      // TODO
    });

  });
}
