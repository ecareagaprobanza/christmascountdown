/// Points at content the user hosts themselves (their own PHP/Hostinger
/// hosting per the megaprompt spec) — not something this codebase can
/// supply. If `playlist.json` isn't reachable at this URL yet, the Music
/// screen simply shows an empty/"no playlist yet" state until it is.
///
/// Expected JSON shape (an array of track objects):
/// ```json
/// [
///   {
///     "id": "silent-night",
///     "title": "Silent Night",
///     "artist": "Your Artist Name",
///     "streamUrl": "https://your-host.example.com/audio/silent-night.mp3",
///     "coverArtUrl": "https://your-host.example.com/covers/silent-night.jpg",
///     "isPremium": false
///   }
/// ]
/// ```
abstract final class RemoteConfig {
  static const String musicPlaylistUrl = 'https://enekokareaga.com/christmascountdown/playlist.json';
}
