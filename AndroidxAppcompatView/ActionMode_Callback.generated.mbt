///|
/// java: androidx.appcompat.view.ActionMode$Callback
/// shell: name only
pub struct ActionMode_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ActionMode_Callback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ActionMode_Callback with fn from_jobject(
  obj,
) {
  ActionMode_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ActionMode_Callback with fn static_class_name() {
  Some(b"androidx/appcompat/view/ActionMode$Callback")
}

///|
pub impl Eq for ActionMode_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ActionMode_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ActionMode_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActionMode_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActionMode_Callback with Eq::{equal, not_equal}

///|
pub extend ActionMode_Callback with Hash::{hash_combine, hash}

///|
pub extend ActionMode_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for ActionMode_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ActionMode_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActionMode_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsActionMode_Callback {
  fn as_action_mode_callback(Self) -> ActionMode_Callback
}

///|
pub impl IsActionMode_Callback for ActionMode_Callback with fn as_action_mode_callback(
  self,
) {
  self
}

///|
pub extend ActionMode_Callback with IsActionMode_Callback::{
  as_action_mode_callback,
}
