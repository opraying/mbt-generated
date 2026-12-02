/// java: com.google.android.material.shape.StateListSizeChange
/// shell: name only
pub struct StateListSizeChange(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for StateListSizeChange with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for StateListSizeChange with from_jobject(obj) {
  StateListSizeChange(obj)
}

pub impl @JniRuntime.JavaObject for StateListSizeChange with static_class_name() {
  Some(b"com/google/android/material/shape/StateListSizeChange")
}

pub impl Eq for StateListSizeChange with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for StateListSizeChange with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for StateListSizeChange with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend StateListSizeChange with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend StateListSizeChange with Eq::{equal, not_equal}

pub extend StateListSizeChange with Hash::{hash_combine, hash}

pub extend StateListSizeChange with Show::{output, to_string}

pub impl @debug.Debug for StateListSizeChange with to_repr(self) {
  @debug.Repr::opaque_("StateListSizeChange", @debug.Repr::literal(self.0.to_string()))
}

pub extend StateListSizeChange with @debug.Debug::{to_repr}

pub(open) trait IsStateListSizeChange {
  as_state_list_size_change(Self) -> StateListSizeChange
}

pub impl IsStateListSizeChange for StateListSizeChange with as_state_list_size_change(self) {
  self
}

pub extend StateListSizeChange with IsStateListSizeChange::{as_state_list_size_change}

