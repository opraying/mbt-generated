/// java: androidx.transition.Transition
/// shell: name only
pub struct Transition(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Transition with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Transition with from_jobject(obj) {
  Transition(obj)
}

pub impl @JniRuntime.JavaObject for Transition with static_class_name() {
  Some(b"androidx/transition/Transition")
}

pub impl Eq for Transition with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Transition with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Transition with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Transition with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Transition with Eq::{equal, not_equal}

pub extend Transition with Hash::{hash_combine, hash}

pub extend Transition with Show::{output, to_string}

pub impl @debug.Debug for Transition with to_repr(self) {
  @debug.Repr::opaque_("Transition", @debug.Repr::literal(self.0.to_string()))
}

pub extend Transition with @debug.Debug::{to_repr}

pub(open) trait IsTransition {
  as_transition(Self) -> Transition
}

pub impl IsTransition for Transition with as_transition(self) {
  self
}

pub extend Transition with IsTransition::{as_transition}

