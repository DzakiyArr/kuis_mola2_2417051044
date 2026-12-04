import 'package:flutter_test/flutter_test.dart';
import 'package:kuis_mola2/helper.dart';

void main() {
  group('Pengujian fungsi formatSalam', () {
    test('Mengembalikan teks sapaan untuk input nama normal', () {
      expect(formatSalam('Dzakiy'), 'Halo, Dzakiy');
    });

    test('Melempar ArgumentError saat input nama kosong', () {
      expect(() => formatSalam(''), throwsArgumentError);
    });
  });
}