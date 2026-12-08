///|
/// java: androidx.transition.TransitionSet
/// shell: name only
pub struct TransitionSet(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TransitionSet with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TransitionSet with fn from_jobject(obj) {
  TransitionSet(obj)
}

///|
pub impl @JniRuntime.JavaObject for TransitionSet with fn static_class_name() {
  Some(b"androidx/transition/TransitionSet")
}

///|
pub impl Eq for TransitionSet with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TransitionSet with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TransitionSet with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TransitionSet with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TransitionSet with Eq::{equal, not_equal}

///|
pub extend TransitionSet with Hash::{hash_combine, hash}

///|
pub extend TransitionSet with Show::{output, to_string}

///|
pub impl @debug.Debug for TransitionSet with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TransitionSet",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TransitionSet with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransitionSet {
  fn as_transition_set(Self) -> TransitionSet
}

///|
pub impl IsTransitionSet for TransitionSet with fn as_transition_set(self) {
  self
}

///|
pub extend TransitionSet with IsTransitionSet::{as_transition_set}

///|
pub impl IsTransition for TransitionSet with fn as_transition(self) {
  Transition::from_jobject(self.0)
}

///|
pub extend TransitionSet with IsTransition::{as_transition}
