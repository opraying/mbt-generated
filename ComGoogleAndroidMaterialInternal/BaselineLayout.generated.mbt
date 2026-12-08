///|
/// java: com.google.android.material.internal.BaselineLayout
/// shell: name only
pub struct BaselineLayout(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BaselineLayout with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BaselineLayout with fn from_jobject(obj) {
  BaselineLayout(obj)
}

///|
pub impl @JniRuntime.JavaObject for BaselineLayout with fn static_class_name() {
  Some(b"com/google/android/material/internal/BaselineLayout")
}

///|
pub impl Eq for BaselineLayout with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BaselineLayout with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BaselineLayout with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BaselineLayout with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BaselineLayout with Eq::{equal, not_equal}

///|
pub extend BaselineLayout with Hash::{hash_combine, hash}

///|
pub extend BaselineLayout with Show::{output, to_string}

///|
pub impl @debug.Debug for BaselineLayout with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BaselineLayout",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BaselineLayout with @debug.Debug::{to_repr}

///|
pub(open) trait IsBaselineLayout {
  fn as_baseline_layout(Self) -> BaselineLayout
}

///|
pub impl IsBaselineLayout for BaselineLayout with fn as_baseline_layout(self) {
  self
}

///|
pub extend BaselineLayout with IsBaselineLayout::{as_baseline_layout}
