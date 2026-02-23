class PageConfig {
  final String pageIndexKey;
  final String pageSizeKey;
  final String totalResultsKey;
  final String numberOfPagesKey;
  final String dataKey;

  const PageConfig({
    this.pageIndexKey = 'pageIndex',
    this.pageSizeKey = 'pageSize',
    this.totalResultsKey = 'totalResults',
    this.numberOfPagesKey = 'numberOfPages',
    this.dataKey = 'data',
  });
}
