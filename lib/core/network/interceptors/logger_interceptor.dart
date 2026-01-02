import 'package:dio/dio.dart';
import '../../services/logger_service.dart';

class LoggerInterceptor extends Interceptor {
  final LoggerService logger;

  LoggerInterceptor(this.logger);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logger.info('🚀 [${options.method}] ${options.uri}');
    logger.info('Headers: ${options.headers}');
    if (options.data != null) {
      logger.info('Data: ${options.data}');
    }
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.info('✅ [${response.statusCode}] ${response.requestOptions.uri}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.error('❌ [${err.response?.statusCode}] ${err.requestOptions.uri}', err);
    super.onError(err, handler);
  }
}
