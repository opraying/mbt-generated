///|
/// java: android.view.displayhash.DisplayHashResultCallback
/// shell: name only
pub struct DisplayHashResultCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DisplayHashResultCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DisplayHashResultCallback with fn from_jobject(
  obj,
) {
  DisplayHashResultCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for DisplayHashResultCallback with fn static_class_name() {
  Some(b"android/view/displayhash/DisplayHashResultCallback")
}

///|
pub impl Eq for DisplayHashResultCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DisplayHashResultCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DisplayHashResultCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DisplayHashResultCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DisplayHashResultCallback with Eq::{equal, not_equal}

///|
pub extend DisplayHashResultCallback with Hash::{hash_combine, hash}

///|
pub extend DisplayHashResultCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for DisplayHashResultCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DisplayHashResultCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DisplayHashResultCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsDisplayHashResultCallback {
  fn as_display_hash_result_callback(Self) -> DisplayHashResultCallback
}

///|
pub impl IsDisplayHashResultCallback for DisplayHashResultCallback with fn as_display_hash_result_callback(
  self,
) {
  self
}

///|
pub extend DisplayHashResultCallback with IsDisplayHashResultCallback::{
  as_display_hash_result_callback,
}
