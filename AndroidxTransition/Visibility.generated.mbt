/// java: androidx.transition.Visibility
/// shell: name only
pub struct Visibility(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Visibility with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Visibility with from_jobject(obj) {
  Visibility(obj)
}

pub impl @JniRuntime.JavaObject for Visibility with static_class_name() {
  Some(b"androidx/transition/Visibility")
}

pub impl Eq for Visibility with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Visibility with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Visibility with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Visibility with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Visibility with Eq::{equal, not_equal}

pub extend Visibility with Hash::{hash_combine, hash}

pub extend Visibility with Show::{output, to_string}

pub impl @debug.Debug for Visibility with to_repr(self) {
  @debug.Repr::opaque_("Visibility", @debug.Repr::literal(self.0.to_string()))
}

pub extend Visibility with @debug.Debug::{to_repr}

pub(open) trait IsVisibility {
  as_visibility(Self) -> Visibility
}

pub impl IsVisibility for Visibility with as_visibility(self) {
  self
}

pub extend Visibility with IsVisibility::{as_visibility}

pub impl IsTransition for Visibility with as_transition(self) {
  Transition::from_jobject(self.0)
}

pub extend Visibility with IsTransition::{as_transition}

