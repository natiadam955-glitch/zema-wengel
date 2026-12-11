import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;

enum StudioApiError { notConfigured, invalidResponse, requestFailed }

class StudioApiException implements Exception {
  const StudioApiException(this.kind);

  final StudioApiError kind;
}

class StudioJob {
  const StudioJob(this.id);

  final String id;
}

class StudioApi {
  const StudioApi({
    this.baseUrl = const String.fromEnvironment('STUDIO_API_BASE_URL'),
    http.Client? client,
  }) : _client = client;

  final String baseUrl;
  final http.Client? _client;

  Future<StudioJob> submit({
    required String filename,
    required Uint8List bytes,
    required String prompt,
    required String lyrics,
    required String kignit,
  }) async {
    final uri = _conversionUri();
    final request = http.MultipartRequest('POST', uri)
      ..headers['Accept'] = 'application/json'
      ..fields['prompt'] = prompt
      ..fields['lyrics'] = lyrics
      ..fields['kignit'] = kignit
      ..files.add(
        http.MultipartFile.fromBytes('audio', bytes, filename: filename),
      );

    final client = _client ?? http.Client();
    late int statusCode;
    late String body;
    try {
      final response = await client
          .send(request)
          .timeout(const Duration(minutes: 2));
      statusCode = response.statusCode;
      body = await response.stream.bytesToString().timeout(
        const Duration(minutes: 1),
      );
    } on http.ClientException {
      throw const StudioApiException(StudioApiError.requestFailed);
    } on TimeoutException {
      throw const StudioApiException(StudioApiError.requestFailed);
    } finally {
      if (_client == null) client.close();
    }

    if (statusCode != 200 && statusCode != 202) {
      throw const StudioApiException(StudioApiError.requestFailed);
    }

    Object? decoded;
    try {
      decoded = jsonDecode(body);
    } on FormatException {
      throw const StudioApiException(StudioApiError.invalidResponse);
    }
    if (decoded is! Map<String, dynamic>) {
      throw const StudioApiException(StudioApiError.invalidResponse);
    }
    final jobId = decoded['job_id'] ?? decoded['jobId'];
    if (jobId is! String || jobId.trim().isEmpty) {
      throw const StudioApiException(StudioApiError.invalidResponse);
    }
    return StudioJob(jobId);
  }

  Uri _conversionUri() {
    if (baseUrl.trim().isEmpty) {
      throw const StudioApiException(StudioApiError.notConfigured);
    }
    final base = Uri.tryParse(baseUrl);
    if (base == null ||
        !base.hasAuthority ||
        base.userInfo.isNotEmpty ||
        (base.scheme != 'https' && !_isLoopback(base.host))) {
      throw const StudioApiException(StudioApiError.notConfigured);
    }
    return base.resolve('/v1/studio/conversions');
  }

  bool _isLoopback(String host) =>
      host == 'localhost' || host == '127.0.0.1' || host == '10.0.2.2';
}
