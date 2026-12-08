///|
/// java: com.google.android.material.internal.CheckableImageButton
/// shell: name only
pub struct CheckableImageButton(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CheckableImageButton with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CheckableImageButton with fn from_jobject(
  obj,
) {
  CheckableImageButton(obj)
}

///|
pub impl @JniRuntime.JavaObject for CheckableImageButton with fn static_class_name() {
  Some(b"com/google/android/material/internal/CheckableImageButton")
}

///|
pub impl Eq for CheckableImageButton with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CheckableImageButton with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CheckableImageButton with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CheckableImageButton with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CheckableImageButton with Eq::{equal, not_equal}

///|
pub extend CheckableImageButton with Hash::{hash_combine, hash}

///|
pub extend CheckableImageButton with Show::{output, to_string}

///|
pub impl @debug.Debug for CheckableImageButton with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CheckableImageButton",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CheckableImageButton with @debug.Debug::{to_repr}

///|
pub(open) trait IsCheckableImageButton {
  fn as_checkable_image_button(Self) -> CheckableImageButton
}

///|
pub impl IsCheckableImageButton for CheckableImageButton with fn as_checkable_image_button(
  self,
) {
  self
}

///|
pub extend CheckableImageButton with IsCheckableImageButton::{
  as_checkable_image_button,
}
