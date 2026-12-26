import 'package:flutter_test/flutter_test.dart';

import 'package:cgv/main.dart';

void main() {
  testWidgets('홈 화면에 영화 목록 제목이 보인다', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('가장 인기있는'), findsOneWidget);

    // 테스트에서는 인터넷 이미지를 받지 못해 NetworkImageLoadException 이 난다. 그 오류만 무시한다.
    final error = tester.takeException();
    if (error != null) {
      expect(error.toString(), contains('HTTP request failed'));
    }
  });
}
