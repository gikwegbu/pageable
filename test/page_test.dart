import 'package:flutter_test/flutter_test.dart';
import 'package:pageable/pageable.dart';

class MockData extends BaseData {
  final int id;
  final String title;

  const MockData({required this.id, required this.title});

  factory MockData.fromJson(Map<String, dynamic> json) {
    return MockData(id: json['id'], title: json['title']);
  }

  Map<String, dynamic> toJson() => {'id': id, 'title': title};

  @override
  List<Object?> get props => [id, title];
}

void main() {
  group('Page', () {
    final standardJson = {
      'pageIndex': 1,
      'pageSize': 2,
      'totalResults': 10,
      'numberOfPages': 5,
      'data': [
        {'id': 1, 'title': 'Item 1'},
        {'id': 2, 'title': 'Item 2'},
      ],
      'extra': 'value',
    };

    test('fromJson parses standard API response correctly', () {
      final page = Page<MockData>.fromJson(standardJson, MockData.fromJson);
      expect(page.pageIndex, 1);
      expect(page.pageSize, 2);
      expect(page.totalResults, 10);
      expect(page.numberOfPages, 5);
      expect(page.data?.length, 2);
      expect(page.data?[0].id, 1);
      expect(page.meta['extra'], 'value');
    });

    test('fromJson handles empty data gracefully', () {
      final json = {...standardJson, 'data': []};
      final page = Page<MockData>.fromJson(json, MockData.fromJson);
      expect(page.data, isEmpty);
    });

    test('fromJson handles null data gracefully', () {
      final json = {...standardJson};
      json.remove('data');
      final page = Page<MockData>.fromJson(json, MockData.fromJson);
      expect(page.data, isNull);
    });

    test('fromJson with custom PageConfig maps renamed fields', () {
      final customJson = {
        'current': 1,
        'size': 2,
        'total': 10,
        'pages': 5,
        'results': [
          {'id': 1, 'title': 'Item 1'},
        ],
      };
      const config = PageConfig(
        pageIndexKey: 'current',
        pageSizeKey: 'size',
        totalResultsKey: 'total',
        numberOfPagesKey: 'pages',
        dataKey: 'results',
      );
      final page = Page<MockData>.fromJson(customJson, MockData.fromJson,
          config: config);
      expect(page.pageIndex, 1);
      expect(page.pageSize, 2);
      expect(page.totalResults, 10);
      expect(page.numberOfPages, 5);
      expect(page.data?.length, 1);
    });

    test('meta captures all extra fields', () {
      final json = {
        'pageIndex': 1,
        'data': [],
        'nextCursor': 'abc',
        'hasMore': true,
        'region': 'UK',
      };
      final page = Page<MockData>.fromJson(json, MockData.fromJson);
      expect(page.meta['nextCursor'], 'abc');
      expect(page.meta['hasMore'], true);
      expect(page.meta['region'], 'UK');
    });

    test('copyWith returns new instance with updated fields', () {
      final page = Page<MockData>(
        data: [const MockData(id: 1, title: 'Item 1')],
        meta: {'pageIndex': 1},
      );
      final updated = page.copyWith(data: []);
      expect(updated.data, isEmpty);
      expect(updated.meta['pageIndex'], 1);

      final updatedMeta = page.copyWith(meta: {'pageIndex': 2});
      expect(updatedMeta.meta['pageIndex'], 2);
      expect(updatedMeta.data?.length, 1);
    });

    test('append correctly merges two pages', () {
      final page1 = Page<MockData>(
        data: [const MockData(id: 1, title: 'Item 1')],
        meta: {'pageIndex': 1},
      );
      final page2 = Page<MockData>(
        data: [const MockData(id: 2, title: 'Item 2')],
        meta: {'pageIndex': 2},
      );
      final combined = page1.append(page2);
      expect(combined.data?.length, 2);
      expect(combined.data?[0].id, 1);
      expect(combined.data?[1].id, 2);
      expect(combined.pageIndex, 2);
    });

    test('append on empty page works', () {
      const page1 = Page<MockData>(data: []);
      final page2 = Page<MockData>(data: [const MockData(id: 1, title: 'A')]);
      final combined = page1.append(page2);
      expect(combined.data?.length, 1);
    });

    test('toJson correctly serialises back to map', () {
      final page = Page<MockData>(
        data: [const MockData(id: 1, title: 'Item 1')],
        meta: {'pageIndex': 1, 'extra': 'test'},
      );
      final json = page.toJson();
      expect(json['data'], isList);
      expect(json['data'][0]['id'], 1);
      expect(json['pageIndex'], 1);
      expect(json['extra'], 'test');
    });

    test('equality works via Equatable', () {
      final page1 = Page<MockData>(
        data: [const MockData(id: 1, title: 'Item 1')],
        meta: {'pageIndex': 1},
      );
      final page2 = Page<MockData>(
        data: [const MockData(id: 1, title: 'Item 1')],
        meta: {'pageIndex': 1},
      );
      final page3 = Page<MockData>(
        data: [const MockData(id: 2, title: 'Item 2')],
        meta: {'pageIndex': 1},
      );

      expect(page1, equals(page2));
      expect(page1, isNot(equals(page3)));
    });
  });
}
