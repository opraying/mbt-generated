///|
/// java: androidx.customview.view.AbsSavedState
/// shell: name only
pub struct AbsSavedState(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AbsSavedState with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AbsSavedState with fn from_jobject(obj) {
  AbsSavedState(obj)
}

///|
pub impl @JniRuntime.JavaObject for AbsSavedState with fn static_class_name() {
  Some(b"androidx/customview/view/AbsSavedState")
}

///|
pub impl Eq for AbsSavedState with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AbsSavedState with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AbsSavedState with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AbsSavedState with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AbsSavedState with Eq::{equal, not_equal}

///|
pub extend AbsSavedState with Hash::{hash_combine, hash}

///|
pub extend AbsSavedState with Show::{output, to_string}

///|
pub impl @debug.Debug for AbsSavedState with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AbsSavedState",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AbsSavedState with @debug.Debug::{to_repr}

///|
pub(open) trait IsAbsSavedState {
  fn as_abs_saved_state(Self) -> AbsSavedState
}

///|
pub impl IsAbsSavedState for AbsSavedState with fn as_abs_saved_state(self) {
  self
}

///|
pub extend AbsSavedState with IsAbsSavedState::{as_abs_saved_state}
