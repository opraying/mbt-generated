///|
/// java: android.hardware.display.DisplayManager
/// shell: name only
pub struct DisplayManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayManager with fn from_jobject(obj) {
  DisplayManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayManager with fn static_class_name() {
  Some(b"android/hardware/display/DisplayManager")
}

///|
pub impl Eq for DisplayManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayManager with Eq::{equal, not_equal}

///|
pub extend DisplayManager with Hash::{hash_combine, hash}

///|
pub extend DisplayManager with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayManager {
  fn as_display_manager(Self) -> DisplayManager
}

///|
pub impl IsDisplayManager for DisplayManager with fn as_display_manager(self) {
  self
}

///|
pub extend DisplayManager with IsDisplayManager::{as_display_manager}
