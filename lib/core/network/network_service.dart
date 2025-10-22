import 'package:drawer/env.dart';

import 'package:drawer/injection_container.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:drawer/core/network/connectivity_info.dart';
import 'package:drawer/core/storage/storage_hive.dart';

class NetworkService {
  StorageHive storage = getIt<StorageHive>();

  Dio httpClient = Dio();
  final Dio _httpClient2 = Dio();
  final Dio _tokenDio = Dio();

  NetworkService(ConnectivityInfo connectivityInfo) {
    init(connectivityInfo);
  }

  init(ConnectivityInfo connectivityInfo) {
    httpClient.options.baseUrl = baseUrl;
    httpClient.options.connectTimeout = const Duration(seconds: 20);
    httpClient.options.sendTimeout = const Duration(seconds: 60);
    httpClient.options.receiveTimeout = const Duration(seconds: 60);
    httpClient.options.headers.addAll({'Accept-Language': 'tk'});

    _tokenDio.options.baseUrl = baseUrl;
    _tokenDio.options.headers = httpClient.options.headers;

    httpClient.interceptors.add(
      QueuedInterceptorsWrapper(
        onError: onError,
        onRequest: (options, handler) async {
          if (!await connectivityInfo.isConnected()) {
            await Future.delayed(const Duration(seconds: 1));
            connectivityInfo.showNoInternetDialog();
            return handler.reject(
              DioException.connectionError(
                requestOptions: options,
                reason: 'No internet',
              ),
            );
          } else {
            return handler.next(options);
          }
        },
      ),
    );

    final String? token = storage.box?.get('access');
    if (token != null) {
      setToken(token);
    }
  }

  changeLocale(String locale) {
    httpClient.options.headers['Accept-Language'] = locale;
  }

  setToken(String token) {
    httpClient.options.headers['Authorization'] = 'Bearer $token';
  }

  setTokens(String accessToken, String refreshToken) {
    setToken(accessToken);
    storage.box?.put('access', accessToken);
    storage.box?.put('refresh', refreshToken);
  }

  // logout() {
  //   removeTokens();
  //   getIt<AuthController>().logout();
  // }

  removeTokens() {
    httpClient.options.headers['Authorization'] = null;
    storage.box?.delete('access');
    storage.box?.delete('refresh');
  }

  String? getAccessToken() {
    return storage.box?.get('access');
  }

  bool isLoggedIn() {
    String s = storage.box?.get('access') ?? '';
    return s.isNotEmpty;
  }

  onError(DioException e, ErrorInterceptorHandler handler) async {
    if (e.response?.statusCode == 401 || e.response?.statusCode == 403) {
      if (await _refreshToken()) {
        // logout();
        return handler.next(e);
      }
      try {
        RequestOptions options = e.requestOptions;
        options.headers['Authorization'] =
            'Bearer ${storage.box?.get('access')}';
        Response res = await _httpClient2.fetch(options);
        return handler.resolve(res);
      } on DioException catch (err) {
        if (err.response?.statusCode == 401 ||
            err.response?.statusCode == 403) {
          // logout();
        }

        return handler.next(err);
      }
    }
    return handler.next(e);
  }

  Future<bool> _refreshToken() async {
    try {
      final refToken = storage.box?.get('refresh') ?? '';

      var response = await _tokenDio.post(
        "/api/token/refresh/",
        data: {'refresh': refToken},
      );

      if (response.statusCode == 200) {
        setTokens(
          response.data?['access'] ?? '',
          response.data?['refresh'] ?? '',
        );
        return false;
      }
      return true;
    } on DioException catch (err) {
      debugPrint(err.toString());
      return true;
    }
  }
}
