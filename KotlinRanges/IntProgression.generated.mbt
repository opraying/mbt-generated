/// java: kotlin.ranges.IntProgression
/// shell: name only
pub struct IntProgression(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for IntProgression with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for IntProgression with from_jobject(obj) {
  IntProgression(obj)
}

pub impl @JniRuntime.JavaObject for IntProgression with static_class_name() {
  Some(b"kotlin/ranges/IntProgression")
}

pub impl Eq for IntProgression with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for IntProgression with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for IntProgression with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend IntProgression with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend IntProgression with Eq::{equal, not_equal}

pub extend IntProgression with Hash::{hash_combine, hash}

pub extend IntProgression with Show::{output, to_string}

pub impl @debug.Debug for IntProgression with to_repr(self) {
  @debug.Repr::opaque_("IntProgression", @debug.Repr::literal(self.0.to_string()))
}

pub extend IntProgression with @debug.Debug::{to_repr}

pub(open) trait IsIntProgression {
  as_int_progression(Self) -> IntProgression
}

pub impl IsIntProgression for IntProgression with as_int_progression(self) {
  self
}

pub extend IntProgression with IsIntProgression::{as_int_progression}

