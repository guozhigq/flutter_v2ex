import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_v2ex/http/topic.dart';
import 'package:html/parser.dart' show parse;

void main() {
  int? parseCount(String header, {String reply = ''}) {
    final box = parse(
      '<div id="Replies">$header<div class="cell" id="r_1">$reply</div></div>',
    ).querySelector('#Replies')!;
    return TopicWebApi.parseReplyCount(box);
  }

  test('parses regular and prefixed reply counts', () {
    expect(parseCount('<div class="cell"><span>123 条回复</span></div>'), 123);
    expect(parseCount('<div class="cell"><span>共 123 条回复</span></div>'), 123);
    expect(parseCount('<div class="cell"><span>0 条回复</span></div>'), 0);
  });

  test('finds counts without relying on the first cell or span', () {
    expect(
      parseCount(
        '<div class="cell"><span>第 2 页</span></div>'
        '<div class="cell"><span>共 </span><strong>1,234</strong> 条回复</div>',
      ),
      1234,
    );
    expect(parseCount('<div>共 123 条回复</div>'), 123);
    expect(
      parseCount('<div><span>2</span><span>123条回复</span></div>'),
      123,
    );
  });

  test('does not mistake reply content for a missing count', () {
    expect(
      parseCount('<div class="cell"><span>第 2 页</span></div>',
          reply: '<span>共 123 条回复</span>'),
      isNull,
    );
    expect(parseCount('<div>共 1,23 条回复</div>'), isNull);
  });
}
