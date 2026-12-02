/// java: android.media.session.MediaSession
/// shell: name only
pub struct MediaSession(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaSession with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaSession with from_jobject(obj) {
  MediaSession(obj)
}

pub impl @JniRuntime.JavaObject for MediaSession with static_class_name() {
  Some(b"android/media/session/MediaSession")
}

pub impl Eq for MediaSession with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaSession with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaSession with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaSession with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaSession with Eq::{equal, not_equal}

pub extend MediaSession with Hash::{hash_combine, hash}

pub extend MediaSession with Show::{output, to_string}

pub impl @debug.Debug for MediaSession with to_repr(self) {
  @debug.Repr::opaque_("MediaSession", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaSession with @debug.Debug::{to_repr}

pub(open) trait IsMediaSession {
  as_media_session(Self) -> MediaSession
}

pub impl IsMediaSession for MediaSession with as_media_session(self) {
  self
}

pub extend MediaSession with IsMediaSession::{as_media_session}

