///|
/// java: android.media.projection.MediaProjection
/// shell: name only
pub struct MediaProjection(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaProjection with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaProjection with fn from_jobject(obj) {
  MediaProjection(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaProjection with fn static_class_name() {
  Some(b"android/media/projection/MediaProjection")
}

///|
pub impl Eq for MediaProjection with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaProjection with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaProjection with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaProjection with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaProjection with Eq::{equal, not_equal}

///|
pub extend MediaProjection with Hash::{hash_combine, hash}

///|
pub extend MediaProjection with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaProjection with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaProjection",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaProjection with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaProjection {
  fn as_media_projection(Self) -> MediaProjection
}

///|
pub impl IsMediaProjection for MediaProjection with fn as_media_projection(self) {
  self
}

///|
pub extend MediaProjection with IsMediaProjection::{as_media_projection}
