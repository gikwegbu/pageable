import 'package:equatable/equatable.dart';
import 'package:pageable/src/base_data.dart';
import 'package:pageable/src/page_config.dart';

class Page<T extends BaseData> extends Equatable {
  final List<T>? data;
  final Map<String, dynamic> meta;

  const Page({this.data, this.meta = const {}});

  int get pageIndex => meta['pageIndex'] ?? 0;
  int get pageSize => meta['pageSize'] ?? 0;
  int get totalResults => meta['totalResults'] ?? 0;
  int get numberOfPages => meta['numberOfPages'] ?? 0;

  factory Page.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT, {
    PageConfig config = const PageConfig(),
  }) {
    final rawData = json[config.dataKey] as List<dynamic>?;
    final List<T>? data =
        rawData?.map((e) => fromJsonT(e as Map<String, dynamic>)).toList();

    final meta = Map<String, dynamic>.from(json);
    meta.remove(config.dataKey);

    // Map keys to standard internal names for getters
    if (config.pageIndexKey != 'pageIndex' &&
        json.containsKey(config.pageIndexKey)) {
      meta['pageIndex'] = json[config.pageIndexKey];
    }
    if (config.pageSizeKey != 'pageSize' &&
        json.containsKey(config.pageSizeKey)) {
      meta['pageSize'] = json[config.pageSizeKey];
    }
    if (config.totalResultsKey != 'totalResults' &&
        json.containsKey(config.totalResultsKey)) {
      meta['totalResults'] = json[config.totalResultsKey];
    }
    if (config.numberOfPagesKey != 'numberOfPages' &&
        json.containsKey(config.numberOfPagesKey)) {
      meta['numberOfPages'] = json[config.numberOfPagesKey];
    }

    return Page(data: data, meta: meta);
  }

  Page<T> copyWith({List<T>? data, Map<String, dynamic>? meta}) {
    return Page(data: data ?? this.data, meta: meta ?? this.meta);
  }

  Page<T> append(Page<T> other) {
    final List<T> combinedData = [...(data ?? []), ...(other.data ?? [])];
    return copyWith(
      data: combinedData,
      meta: other.meta,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data?.map((e) => (e as dynamic).toJson()).toList(),
      ...meta,
    };
  }

  @override
  List<Object?> get props => [data, meta];
}
