///|
/// java: androidx.transition.Visibility
/// shell: name only
pub struct Visibility(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Visibility with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Visibility with fn from_jobject(obj) {
  Visibility(obj)
}

///|
pub impl @JniRuntime.JavaObject for Visibility with fn static_class_name() {
  Some(b"androidx/transition/Visibility")
}

///|
pub impl Eq for Visibility with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Visibility with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Visibility with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Visibility with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Visibility with Eq::{equal, not_equal}

///|
pub extend Visibility with Hash::{hash_combine, hash}

///|
pub extend Visibility with Show::{output, to_string}

///|
pub impl @debug.Debug for Visibility with fn to_repr(self) {
  @debug.Repr::opaque_("Visibility", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Visibility with @debug.Debug::{to_repr}

///|
pub(open) trait IsVisibility {
  fn as_visibility(Self) -> Visibility
}

///|
pub impl IsVisibility for Visibility with fn as_visibility(self) {
  self
}

///|
pub extend Visibility with IsVisibility::{as_visibility}

///|
pub impl IsTransition for Visibility with fn as_transition(self) {
  Transition::from_jobject(self.0)
}

///|
pub extend Visibility with IsTransition::{as_transition}
