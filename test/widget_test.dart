import 'package:flutter_test/flutter_test.dart';
import 'package:ivoire_finance/core/utils/fcfa_formatter.dart';

void main() {
  test('formats FCFA values', () {
    final output = formatFcfa(5000);
    expect(output.contains('5'), true);
    expect(output.contains('FCFA'), true);
  });
}
