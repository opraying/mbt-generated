/// java: androidx.transition.Fade
/// shell: name only
pub struct Fade(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for Fade with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for Fade with from_jobject(obj) {
  Fade(obj)
}

pub impl @JniRuntime.JavaObject for Fade with static_class_name() {
  Some(b"androidx/transition/Fade")
}

pub impl Eq for Fade with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for Fade with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for Fade with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend Fade with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend Fade with Eq::{equal, not_equal}

pub extend Fade with Hash::{hash_combine, hash}

pub extend Fade with Show::{output, to_string}

pub impl @debug.Debug for Fade with to_repr(self) {
  @debug.Repr::opaque_("Fade", @debug.Repr::literal(self.0.to_string()))
}

pub extend Fade with @debug.Debug::{to_repr}

pub(open) trait IsFade {
  as_fade(Self) -> Fade
}

pub impl IsFade for Fade with as_fade(self) {
  self
}

pub extend Fade with IsFade::{as_fade}

pub impl IsTransition for Fade with as_transition(self) {
  Transition::from_jobject(self.0)
}

pub extend Fade with IsTransition::{as_transition}

pub impl IsVisibility for Fade with as_visibility(self) {
  Visibility::from_jobject(self.0)
}

pub extend Fade with IsVisibility::{as_visibility}

