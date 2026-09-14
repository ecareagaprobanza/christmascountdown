/// A single playlist entry, fetched from [RemoteConfig.musicPlaylistUrl]
/// (see that file for the expected JSON shape). Not a Hive model — the
/// playlist itself is cached as raw JSON (see `MusicRepository`), and the
/// audio files are cached separately by `just_audio`'s
/// `LockCachingAudioSource`.
class Track {
  const Track({
    required this.id,
    required this.title,
    required this.artist,
    required this.streamUrl,
    this.coverArtUrl,
    this.isPremium = false,
  });

  factory Track.fromJson(Map<String, dynamic> json) {
    return Track(
      id: json['id'] as String,
      title: json['title'] as String,
      artist: json['artist'] as String,
      streamUrl: json['streamUrl'] as String,
      coverArtUrl: json['coverArtUrl'] as String?,
      isPremium: json['isPremium'] as bool? ?? false,
    );
  }

  final String id;
  final String title;
  final String artist;
  final String streamUrl;
  final String? coverArtUrl;
  final bool isPremium;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'artist': artist,
        'streamUrl': streamUrl,
        'coverArtUrl': coverArtUrl,
        'isPremium': isPremium,
      };
}
