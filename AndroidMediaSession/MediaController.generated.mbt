/// java: android.media.session.MediaController
/// shell: name only
pub struct MediaController(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaController with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaController with from_jobject(obj) {
  MediaController(obj)
}

pub impl @JniRuntime.JavaObject for MediaController with static_class_name() {
  Some(b"android/media/session/MediaController")
}

pub impl Eq for MediaController with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaController with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaController with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaController with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaController with Eq::{equal, not_equal}

pub extend MediaController with Hash::{hash_combine, hash}

pub extend MediaController with Show::{output, to_string}

pub impl @debug.Debug for MediaController with to_repr(self) {
  @debug.Repr::opaque_("MediaController", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaController with @debug.Debug::{to_repr}

pub(open) trait IsMediaController {
  as_media_controller(Self) -> MediaController
}

pub impl IsMediaController for MediaController with as_media_controller(self) {
  self
}

pub extend MediaController with IsMediaController::{as_media_controller}

