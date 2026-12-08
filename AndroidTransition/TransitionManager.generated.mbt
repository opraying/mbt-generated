///|
/// java: android.transition.TransitionManager
/// shell: name only
pub struct TransitionManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TransitionManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TransitionManager with fn from_jobject(obj) {
  TransitionManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for TransitionManager with fn static_class_name() {
  Some(b"android/transition/TransitionManager")
}

///|
pub impl Eq for TransitionManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TransitionManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TransitionManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TransitionManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TransitionManager with Eq::{equal, not_equal}

///|
pub extend TransitionManager with Hash::{hash_combine, hash}

///|
pub extend TransitionManager with Show::{output, to_string}

///|
pub impl @debug.Debug for TransitionManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "TransitionManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend TransitionManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsTransitionManager {
  fn as_transition_manager(Self) -> TransitionManager
}

///|
pub impl IsTransitionManager for TransitionManager with fn as_transition_manager(
  self,
) {
  self
}

///|
pub extend TransitionManager with IsTransitionManager::{as_transition_manager}
