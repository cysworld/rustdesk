import 'package:flutter_hbb/utils/tooltip_label_binding.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('A node without a label is named after its tooltip', () {
    final args = tooltipAsLabel({#id: 3, #label: '', #tooltip: 'Settings'});
    expect(args[#label], 'Settings');
    expect(args[#id], 3);
  });

  test('A labeled node keeps its own label', () {
    final args = tooltipAsLabel({#label: 'ID', #tooltip: 'Copy ID'});
    expect(args[#label], 'ID');
  });
}
