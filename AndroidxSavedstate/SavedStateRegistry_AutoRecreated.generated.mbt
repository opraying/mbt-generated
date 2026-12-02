/// java: androidx.savedstate.SavedStateRegistry$AutoRecreated
/// shell: name only
pub struct SavedStateRegistry_AutoRecreated(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SavedStateRegistry_AutoRecreated with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SavedStateRegistry_AutoRecreated with from_jobject(obj) {
  SavedStateRegistry_AutoRecreated(obj)
}

pub impl @JniRuntime.JavaObject for SavedStateRegistry_AutoRecreated with static_class_name() {
  Some(b"androidx/savedstate/SavedStateRegistry$AutoRecreated")
}

pub impl Eq for SavedStateRegistry_AutoRecreated with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SavedStateRegistry_AutoRecreated with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SavedStateRegistry_AutoRecreated with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SavedStateRegistry_AutoRecreated with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SavedStateRegistry_AutoRecreated with Eq::{equal, not_equal}

pub extend SavedStateRegistry_AutoRecreated with Hash::{hash_combine, hash}

pub extend SavedStateRegistry_AutoRecreated with Show::{output, to_string}

pub impl @debug.Debug for SavedStateRegistry_AutoRecreated with to_repr(self) {
  @debug.Repr::opaque_("SavedStateRegistry_AutoRecreated", @debug.Repr::literal(self.0.to_string()))
}

pub extend SavedStateRegistry_AutoRecreated with @debug.Debug::{to_repr}

pub(open) trait IsSavedStateRegistry_AutoRecreated {
  as_saved_state_registry_auto_recreated(Self) -> SavedStateRegistry_AutoRecreated
}

pub impl IsSavedStateRegistry_AutoRecreated for SavedStateRegistry_AutoRecreated with as_saved_state_registry_auto_recreated(self) {
  self
}

pub extend SavedStateRegistry_AutoRecreated with IsSavedStateRegistry_AutoRecreated::{as_saved_state_registry_auto_recreated}

