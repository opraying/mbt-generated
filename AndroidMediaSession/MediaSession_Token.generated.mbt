/// java: android.media.session.MediaSession$Token
/// shell: name only
pub struct MediaSession_Token(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaSession_Token with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaSession_Token with from_jobject(obj) {
  MediaSession_Token(obj)
}

pub impl @JniRuntime.JavaObject for MediaSession_Token with static_class_name() {
  Some(b"android/media/session/MediaSession$Token")
}

pub impl Eq for MediaSession_Token with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaSession_Token with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaSession_Token with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaSession_Token with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaSession_Token with Eq::{equal, not_equal}

pub extend MediaSession_Token with Hash::{hash_combine, hash}

pub extend MediaSession_Token with Show::{output, to_string}

pub impl @debug.Debug for MediaSession_Token with to_repr(self) {
  @debug.Repr::opaque_("MediaSession_Token", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaSession_Token with @debug.Debug::{to_repr}

pub(open) trait IsMediaSession_Token {
  as_media_session_token(Self) -> MediaSession_Token
}

pub impl IsMediaSession_Token for MediaSession_Token with as_media_session_token(self) {
  self
}

pub extend MediaSession_Token with IsMediaSession_Token::{as_media_session_token}

