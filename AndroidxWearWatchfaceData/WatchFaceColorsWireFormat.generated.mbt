///|
/// java: androidx.wear.watchface.data.WatchFaceColorsWireFormat
/// shell: name only
pub struct WatchFaceColorsWireFormat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WatchFaceColorsWireFormat with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceColorsWireFormat with fn from_jobject(
  obj,
) {
  WatchFaceColorsWireFormat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WatchFaceColorsWireFormat with fn static_class_name() {
  Some(b"androidx/wear/watchface/data/WatchFaceColorsWireFormat")
}

///|
pub impl Eq for WatchFaceColorsWireFormat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WatchFaceColorsWireFormat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WatchFaceColorsWireFormat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WatchFaceColorsWireFormat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WatchFaceColorsWireFormat with Eq::{equal, not_equal}

///|
pub extend WatchFaceColorsWireFormat with Hash::{hash_combine, hash}

///|
pub extend WatchFaceColorsWireFormat with Show::{output, to_string}

///|
pub impl @debug.Debug for WatchFaceColorsWireFormat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WatchFaceColorsWireFormat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WatchFaceColorsWireFormat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWatchFaceColorsWireFormat {
  fn as_watch_face_colors_wire_format(Self) -> WatchFaceColorsWireFormat
}

///|
pub impl IsWatchFaceColorsWireFormat for WatchFaceColorsWireFormat with fn as_watch_face_colors_wire_format(
  self,
) {
  self
}

///|
pub extend WatchFaceColorsWireFormat with IsWatchFaceColorsWireFormat::{
  as_watch_face_colors_wire_format,
}
