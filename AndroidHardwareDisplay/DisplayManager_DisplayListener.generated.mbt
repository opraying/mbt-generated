///|
/// java: android.hardware.display.DisplayManager$DisplayListener
/// shell: name only
pub struct DisplayManager_DisplayListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayManager_DisplayListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayManager_DisplayListener with fn from_jobject(
  obj,
) {
  DisplayManager_DisplayListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayManager_DisplayListener with fn static_class_name() {
  Some(b"android/hardware/display/DisplayManager$DisplayListener")
}

///|
pub impl Eq for DisplayManager_DisplayListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayManager_DisplayListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayManager_DisplayListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayManager_DisplayListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayManager_DisplayListener with Eq::{equal, not_equal}

///|
pub extend DisplayManager_DisplayListener with Hash::{hash_combine, hash}

///|
pub extend DisplayManager_DisplayListener with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayManager_DisplayListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayManager_DisplayListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayManager_DisplayListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayManager_DisplayListener {
  fn as_display_manager_display_listener(Self) -> DisplayManager_DisplayListener
}

///|
pub impl IsDisplayManager_DisplayListener for DisplayManager_DisplayListener with fn as_display_manager_display_listener(
  self,
) {
  self
}

///|
pub extend DisplayManager_DisplayListener with IsDisplayManager_DisplayListener::{
  as_display_manager_display_listener,
}
