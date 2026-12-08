///|
/// java: android.support.wearable.watchface.WatchFaceStyle
/// shell: name only
pub struct WatchFaceStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceStyle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceStyle with fn from_jobject(obj) {
  WatchFaceStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceStyle with fn static_class_name() {
  Some(b"android/support/wearable/watchface/WatchFaceStyle")
}

///|
pub impl Eq for WatchFaceStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceStyle with Eq::{equal, not_equal}

///|
pub extend WatchFaceStyle with Hash::{hash_combine, hash}

///|
pub extend WatchFaceStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceStyle {
  fn as_watch_face_style(Self) -> WatchFaceStyle
}

///|
pub impl IsWatchFaceStyle for WatchFaceStyle with fn as_watch_face_style(self) {
  self
}

///|
pub extend WatchFaceStyle with IsWatchFaceStyle::{as_watch_face_style}
