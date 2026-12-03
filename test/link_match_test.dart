import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_v2ex/utils/utils.dart';
import 'package:html/parser.dart' show parse;

void main() {
  for (final invalid in ['AAAA=AAA', 'gICAgICA']) {
    test('skips invalid encoded content after a valid match: $invalid', () {
      final content = parse('<div>dGVzdHVzZXI= $invalid YWJjZGVm</div>')
          .querySelector('div')!;

      expect(
        Utils.linkMatch(content),
        'dGVzdHVzZXI= (<a href="base64Wechat: testuser">testuser</a>) '
        '$invalid '
        'YWJjZGVm (<a href="base64Wechat: abcdef">abcdef</a>)',
      );
    });
  }
}
