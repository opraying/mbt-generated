///|
/// java: com.google.android.material.internal.ScrimInsetsFrameLayout
/// shell: name only
pub struct ScrimInsetsFrameLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ScrimInsetsFrameLayout with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ScrimInsetsFrameLayout with fn from_jobject(
  obj,
) {
  ScrimInsetsFrameLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for ScrimInsetsFrameLayout with fn static_class_name() {
  Some(b"com/google/android/material/internal/ScrimInsetsFrameLayout")
}

///|
pub impl Eq for ScrimInsetsFrameLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ScrimInsetsFrameLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ScrimInsetsFrameLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ScrimInsetsFrameLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ScrimInsetsFrameLayout with Eq::{equal, not_equal}

///|
pub extend ScrimInsetsFrameLayout with Hash::{hash_combine, hash}

///|
pub extend ScrimInsetsFrameLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for ScrimInsetsFrameLayout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ScrimInsetsFrameLayout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ScrimInsetsFrameLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsScrimInsetsFrameLayout {
  fn as_scrim_insets_frame_layout(Self) -> ScrimInsetsFrameLayout
}

///|
pub impl IsScrimInsetsFrameLayout for ScrimInsetsFrameLayout with fn as_scrim_insets_frame_layout(
  self,
) {
  self
}

///|
pub extend ScrimInsetsFrameLayout with IsScrimInsetsFrameLayout::{
  as_scrim_insets_frame_layout,
}
