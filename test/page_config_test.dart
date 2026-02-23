import 'package:flutter_test/flutter_test.dart';
import 'package:pageable/pageable.dart';

void main() {
  group('PageConfig', () {
    test('default config has correct default key names', () {
      const config = PageConfig();
      expect(config.pageIndexKey, 'pageIndex');
      expect(config.pageSizeKey, 'pageSize');
      expect(config.totalResultsKey, 'totalResults');
      expect(config.numberOfPagesKey, 'numberOfPages');
      expect(config.dataKey, 'data');
    });

    test('custom config correctly overrides each key', () {
      const config = PageConfig(
        pageIndexKey: 'current_page',
        pageSizeKey: 'per_page',
        totalResultsKey: 'total',
        numberOfPagesKey: 'last_page',
        dataKey: 'results',
      );
      expect(config.pageIndexKey, 'current_page');
      expect(config.pageSizeKey, 'per_page');
      expect(config.totalResultsKey, 'total');
      expect(config.numberOfPagesKey, 'last_page');
      expect(config.dataKey, 'results');
    });
  });
}
