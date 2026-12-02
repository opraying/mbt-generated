/// java: androidx.appcompat.view.ActionMode
/// shell: name only
pub struct ActionMode(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for ActionMode with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for ActionMode with from_jobject(obj) {
  ActionMode(obj)
}

pub impl @JniRuntime.JavaObject for ActionMode with static_class_name() {
  Some(b"androidx/appcompat/view/ActionMode")
}

pub impl Eq for ActionMode with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for ActionMode with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for ActionMode with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend ActionMode with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend ActionMode with Eq::{equal, not_equal}

pub extend ActionMode with Hash::{hash_combine, hash}

pub extend ActionMode with Show::{output, to_string}

pub impl @debug.Debug for ActionMode with to_repr(self) {
  @debug.Repr::opaque_("ActionMode", @debug.Repr::literal(self.0.to_string()))
}

pub extend ActionMode with @debug.Debug::{to_repr}

pub(open) trait IsActionMode {
  as_action_mode(Self) -> ActionMode
}

pub impl IsActionMode for ActionMode with as_action_mode(self) {
  self
}

pub extend ActionMode with IsActionMode::{as_action_mode}

