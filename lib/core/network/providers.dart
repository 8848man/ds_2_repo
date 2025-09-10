import '_index.dart';
part 'providers.g.dart';

/// 외부 의존성
@riverpod
Dio dio(ref) => defaultDio;

@riverpod
ApiClient apiClient(ref) => DioApiClient(ref.watch(dioProvider));
