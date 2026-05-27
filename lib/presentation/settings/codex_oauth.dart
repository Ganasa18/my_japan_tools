import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:http/io_client.dart';
import 'package:my_japan_tools/utils/logger/logger.dart';
import 'package:url_launcher/url_launcher.dart';

const _clientId = 'app_EMoamEEZ73f0CkXaXp7hrann';
const _redirectUri = 'http://localhost:1455/auth/callback';
const _authUrl = 'https://auth.openai.com/oauth/authorize';
const _tokenUrl = 'https://auth.openai.com/oauth/token';
const _storage = FlutterSecureStorage();

class OpenAITokens {
  final String accessToken, refreshToken, email, expiry;
  const OpenAITokens({
    required this.accessToken,
    required this.refreshToken,
    required this.email,
    required this.expiry,
  });
}

Future<OpenAITokens?> loadOpenAITokens() async {
  final token = await _storage.read(key: 'openai_access_token');
  if (token == null) return null;
  return OpenAITokens(
    accessToken: token,
    refreshToken: await _storage.read(key: 'openai_refresh_token') ?? '',
    email: await _storage.read(key: 'openai_email') ?? '',
    expiry: await _storage.read(key: 'openai_expiry') ?? '',
  );
}

Future<void> clearOpenAITokens() async {
  await _storage.deleteAll();
}

Future<OpenAITokens> loginOpenAI() async {
  final verifier = _verifier();
  final challenge = _challenge(verifier);
  final state = _verifier().substring(0, 16);

  final server = await HttpServer.bind('localhost', 1455);

  final uri = Uri.parse(_authUrl).replace(
    queryParameters: {
      'client_id': _clientId,
      'response_type': 'code',
      'redirect_uri': _redirectUri,
      'scope': 'openid email profile offline_access',
      'state': state,
      'code_challenge': challenge,
      'code_challenge_method': 'S256',
      'codex_cli_simplified_flow': 'true',
      'prompt': 'login',
    },
  );

  AppLogger.debug('[OAuth] Step 1 — Browser dibuka: $uri');

  final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
  if (!launched) {
    await server.close(force: true);
    throw Exception(
      'Tidak bisa membuka browser. Pastikan ada browser terinstall.',
    );
  }

  AppLogger.debug('[OAuth] Step 2 — Menunggu callback di localhost:1455 ...');

  final req = await server.first.timeout(
    const Duration(minutes: 5),
    onTimeout: () {
      server.close(force: true);
      throw Exception('Login timeout (5 menit). Coba lagi.');
    },
  );
  final code = req.uri.queryParameters['code'] ?? '';
  AppLogger.debug(
    '[OAuth] Step 3 — Callback diterima. code=${code.substring(0, code.length.clamp(0, 12))}...',
  );

  req.response
    ..statusCode = 200
    ..headers.contentType = ContentType.html
    ..write('''<!DOCTYPE html><html>
<head><meta http-equiv="refresh" content="1;url=myjapantools://oauth-done"></head>
<body style="font-family:sans-serif;padding:40px;text-align:center">
  <h2>✓ Login berhasil!</h2>
  <p>Kembali ke aplikasi...</p>
  <a href="myjapantools://oauth-done"
     style="display:inline-block;margin-top:16px;padding:12px 24px;background:#6C63FF;color:white;border-radius:8px;text-decoration:none">
    Tap jika tidak otomatis
  </a>
</body></html>''')
    ..close();
  await server.close();

  if (code.isEmpty) throw Exception('Authorization code tidak diterima');

  AppLogger.debug('[OAuth] Step 4 — Token exchange ke $_tokenUrl ...');

  final resp = await _postWithDohFallback(_tokenUrl, {
    'grant_type': 'authorization_code',
    'client_id': _clientId,
    'code': code,
    'redirect_uri': _redirectUri,
    'code_verifier': verifier,
  });

  AppLogger.debug('[OAuth] Step 5 — Response status: ${resp.statusCode}');

  if (resp.statusCode != 200) {
    AppLogger.debug('[OAuth] GAGAL body: ${resp.body}');
    throw Exception('Token exchange gagal: ${resp.statusCode} ${resp.body}');
  }

  final data = jsonDecode(resp.body) as Map<String, dynamic>;
  final accessToken = data['access_token'] as String;
  final refreshToken = data['refresh_token'] as String? ?? '';
  final expiresIn = data['expires_in'] as int? ?? 3600;
  final expiry = DateTime.now()
      .add(Duration(seconds: expiresIn))
      .toIso8601String();

  AppLogger.debug(
    '[OAuth] Step 6 — Access token diterima. expires_in=${expiresIn}s, expiry=$expiry',
  );

  String email = '';
  final idToken = data['id_token'] as String? ?? '';
  if (idToken.isNotEmpty) {
    try {
      final parts = idToken.split('.');
      final payload = jsonDecode(
        utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
      );
      email = payload['email'] as String? ?? '';
      AppLogger.debug('[OAuth] Step 7 — Email dari ID token: $email');
    } catch (e) {
      AppLogger.debug('[OAuth] Step 7 — Gagal parse ID token: $e');
    }
  }

  await _storage.write(key: 'openai_access_token', value: accessToken);
  await _storage.write(key: 'openai_refresh_token', value: refreshToken);
  await _storage.write(key: 'openai_email', value: email);
  await _storage.write(key: 'openai_expiry', value: expiry);

  AppLogger.debug(
    '[OAuth] ✓ SELESAI — Token tersimpan. Siap digunakan ke api.openai.com/v1',
  );
  AppLogger.debug(
    '[OAuth] Hit endpoint: POST https://api.openai.com/v1/chat/completions',
  );
  AppLogger.debug(
    '[OAuth] Header: Authorization: Bearer ${accessToken.substring(0, 12)}...',
  );

  return OpenAITokens(
    accessToken: accessToken,
    refreshToken: refreshToken,
    email: email,
    expiry: expiry,
  );
}

// ── Helpers ────────────────────────────────────────────────────────────────

String _verifier() {
  final bytes = List<int>.generate(32, (_) => Random.secure().nextInt(256));
  return base64Url.encode(bytes).replaceAll('=', '');
}

String _challenge(String verifier) => base64Url
    .encode(sha256.convert(utf8.encode(verifier)).bytes)
    .replaceAll('=', '');

// ── DNS-over-HTTPS fallback ────────────────────────────────────────────────
// System DNS di beberapa ISP Indonesia memblokir auth.openai.com.
// Jika request gagal dengan DNS error, coba resolve via Cloudflare DoH
// lalu connect langsung ke IP dengan SNI yang benar agar TLS tetap valid.

const _browserHeaders = {
  'Content-Type': 'application/x-www-form-urlencoded',
  'Accept': 'application/json',
  'User-Agent':
      'Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 Chrome/124.0 Mobile Safari/537.36',
};

Future<http.Response> _postWithDohFallback(
  String url,
  Map<String, String> body,
) async {
  final uri = Uri.parse(url);

  // 1. Coba request normal dulu
  try {
    return await http
        .post(uri, headers: _browserHeaders, body: body)
        .timeout(const Duration(seconds: 15));
  } catch (e) {
    if (!_isDnsError(e)) rethrow;
  }

  // 2. System DNS gagal → resolve via Cloudflare DoH (1.1.1.1)
  final ip = await _resolveViaDoh(uri.host);
  if (ip == null) {
    throw Exception(
      'Koneksi ke ${uri.host} diblokir ISP.\n'
      'Aktifkan VPN (misal Cloudflare WARP / 1.1.1.1) lalu coba login lagi.',
    );
  }

  // 3. Connect langsung ke IP — HttpClient handle TLS + SNI dari uri.host otomatis
  final dartClient = HttpClient()
    ..connectionFactory = (url, _, __) =>
        Socket.startConnect(ip, url.port == -1 ? 443 : url.port);
  final ioClient = IOClient(dartClient);
  try {
    return await ioClient
        .post(uri, headers: _browserHeaders, body: body)
        .timeout(const Duration(seconds: 15));
  } finally {
    ioClient.close();
  }
}

bool _isDnsError(Object e) {
  final msg = e.toString().toLowerCase();
  return msg.contains('errno=7') ||
      msg.contains('host lookup') ||
      msg.contains('failed host lookup') ||
      msg.contains('no address associated');
}

Future<String?> _resolveViaDoh(String hostname) async {
  try {
    final res = await http
        .get(
          Uri.parse('https://1.1.1.1/dns-query?name=$hostname&type=A'),
          headers: {'Accept': 'application/dns-json'},
        )
        .timeout(const Duration(seconds: 10));
    if (res.statusCode == 200) {
      final answers = (jsonDecode(res.body)['Answer'] as List?)
          ?.whereType<Map>()
          .where((a) => a['type'] == 1)
          .toList();
      return answers?.isNotEmpty == true
          ? answers!.first['data'] as String?
          : null;
    }
  } catch (_) {}
  return null;
}
