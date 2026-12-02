/// java: com.google.android.material.shape.StateListCornerSize
/// shell: name only
pub struct StateListCornerSize(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for StateListCornerSize with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for StateListCornerSize with from_jobject(obj) {
  StateListCornerSize(obj)
}

pub impl @JniRuntime.JavaObject for StateListCornerSize with static_class_name() {
  Some(b"com/google/android/material/shape/StateListCornerSize")
}

pub impl Eq for StateListCornerSize with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for StateListCornerSize with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for StateListCornerSize with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend StateListCornerSize with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend StateListCornerSize with Eq::{equal, not_equal}

pub extend StateListCornerSize with Hash::{hash_combine, hash}

pub extend StateListCornerSize with Show::{output, to_string}

pub impl @debug.Debug for StateListCornerSize with to_repr(self) {
  @debug.Repr::opaque_("StateListCornerSize", @debug.Repr::literal(self.0.to_string()))
}

pub extend StateListCornerSize with @debug.Debug::{to_repr}

pub(open) trait IsStateListCornerSize {
  as_state_list_corner_size(Self) -> StateListCornerSize
}

pub impl IsStateListCornerSize for StateListCornerSize with as_state_list_corner_size(self) {
  self
}

pub extend StateListCornerSize with IsStateListCornerSize::{as_state_list_corner_size}

