import 'package:flutter_test/flutter_test.dart';
import 'package:pageable/pageable.dart';

class MockData extends BaseData {
  final int id;
  final String name;

  const MockData({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];

  @override
  List<dynamic> fromList(List<dynamic> items) {
    return items.map((e) => MockData(id: e['id'], name: e['name'])).toList();
  }
}

class DefaultBaseData extends BaseData {}

void main() {
  group('BaseData', () {
    test('default fromList returns empty list', () {
      final baseData = DefaultBaseData();
      expect(baseData.fromList([]), []);
    });

    test('default props returns empty list', () {
      final baseData = DefaultBaseData();
      expect(baseData.props, []);
    });

    test('concrete subclass overrides fromList and props', () {
      const mock = MockData(id: 1, name: 'Test');
      expect(mock.id, 1);
      expect(mock.name, 'Test');
      expect(mock.props, [1, 'Test']);

      final items = [
        {'id': 1, 'name': 'A'},
        {'id': 2, 'name': 'B'}
      ];
      final parsed = mock.fromList(items);
      expect(parsed.length, 2);
      expect(parsed[0], const MockData(id: 1, name: 'A'));
    });
  });
}
