import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/features/chat/domain/message_merge.dart';
import 'package:yougc_api/yougc_api.dart';

MessageView _m(String id, String at, {String? content}) =>
    MessageView(id: id, content: content ?? id, createdAt: DateTime.parse(at));

void main() {
  test('du plus récent au plus ancien', () {
    final merged = mergeMessages(
      [_m('b', '2026-12-02T10:01:00Z')],
      [_m('a', '2026-12-02T10:00:00Z'), _m('c', '2026-12-02T10:02:00Z')],
    );

    expect(merged.map((m) => m.id), ['c', 'b', 'a']);
  });

  test('un message connu est remplacé (événement UPDATED)', () {
    final merged = mergeMessages(
      [_m('a', '2026-12-02T10:00:00Z', content: 'avant')],
      [_m('a', '2026-12-02T10:00:00Z', content: 'après')],
    );

    expect(merged, hasLength(1));
    expect(merged.single.content, 'après');
  });

  test('pas de doublon quand REST et WebSocket livrent le même message', () {
    final message = _m('a', '2026-12-02T10:00:00Z');

    expect(mergeMessages([message], [message, message]), hasLength(1));
  });

  test("à date égale, l'ordre d'arrivée est conservé", () {
    final merged = mergeMessages([
      _m('a', '2026-12-02T10:00:00Z'),
      _m('b', '2026-12-02T10:00:00Z'),
    ], const []);

    expect(merged.map((m) => m.id), ['a', 'b']);
  });

  test('un message sans id est ignoré', () {
    final merged = mergeMessages(const [], [MessageView(content: 'sans id')]);

    expect(merged, isEmpty);
  });

  test('un message sans date passe après les autres', () {
    final merged = mergeMessages(
      [MessageView(id: 'x', content: 'x')],
      [_m('a', '2026-12-02T10:00:00Z')],
    );

    expect(merged.map((m) => m.id), ['a', 'x']);
  });
}
