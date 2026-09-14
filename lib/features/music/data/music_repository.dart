import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import '../../../core/constants/remote_config.dart';
import '../../../data/models/music/track.dart';

/// Fetches the remote playlist JSON (see [RemoteConfig.musicPlaylistUrl])
/// and caches the raw response to disk so the playlist itself — track
/// titles/artist/URLs, not the audio — is available offline after the
/// first successful fetch. Falls back to that cache on any network
/// failure, and to an empty list if there's no cache yet (a fresh install
/// with no connectivity, or the URL hasn't been configured).
class MusicRepository {
  static const String _cacheFileName = 'cached_playlist.json';

  Future<List<Track>> fetchPlaylist() async {
    try {
      final response = await http
          .get(Uri.parse(RemoteConfig.musicPlaylistUrl))
          .timeout(const Duration(seconds: 8));
      if (response.statusCode == 200) {
        await _writeCache(response.body);
        return _parse(response.body);
      }
    } catch (error, stackTrace) {
      debugPrint('MusicRepository.fetchPlaylist failed, falling back to cache: $error\n$stackTrace');
    }
    return _readCache();
  }

  List<Track> _parse(String body) {
    final decoded = jsonDecode(body) as List<dynamic>;
    return decoded.map((e) => Track.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<File> _cacheFile() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/$_cacheFileName');
  }

  Future<void> _writeCache(String body) async {
    try {
      final file = await _cacheFile();
      await file.writeAsString(body);
    } catch (_) {
      // Non-fatal — playing from the freshly-fetched list still works
      // this session, it just won't be cached for next time offline.
    }
  }

  Future<List<Track>> _readCache() async {
    try {
      final file = await _cacheFile();
      if (!await file.exists()) return [];
      return _parse(await file.readAsString());
    } catch (_) {
      return [];
    }
  }
}
