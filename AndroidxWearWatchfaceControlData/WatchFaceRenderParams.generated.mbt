///|
/// java: androidx.wear.watchface.control.data.WatchFaceRenderParams
/// shell: name only
pub struct WatchFaceRenderParams(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceRenderParams with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceRenderParams with fn from_jobject(
  obj,
) {
  WatchFaceRenderParams(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceRenderParams with fn static_class_name() {
  Some(b"androidx/wear/watchface/control/data/WatchFaceRenderParams")
}

///|
pub impl Eq for WatchFaceRenderParams with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceRenderParams with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceRenderParams with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceRenderParams with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceRenderParams with Eq::{equal, not_equal}

///|
pub extend WatchFaceRenderParams with Hash::{hash_combine, hash}

///|
pub extend WatchFaceRenderParams with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceRenderParams with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceRenderParams",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceRenderParams with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceRenderParams {
  fn as_watch_face_render_params(Self) -> WatchFaceRenderParams
}

///|
pub impl IsWatchFaceRenderParams for WatchFaceRenderParams with fn as_watch_face_render_params(
  self,
) {
  self
}

///|
pub extend WatchFaceRenderParams with IsWatchFaceRenderParams::{
  as_watch_face_render_params,
}
