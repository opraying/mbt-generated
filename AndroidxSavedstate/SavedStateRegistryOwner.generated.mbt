///|
/// java: androidx.savedstate.SavedStateRegistryOwner
/// shell: name only
pub struct SavedStateRegistryOwner(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistryOwner with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistryOwner with fn from_jobject(
  obj,
) {
  SavedStateRegistryOwner(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistryOwner with fn static_class_name() {
  Some(b"androidx/savedstate/SavedStateRegistryOwner")
}

///|
pub impl Eq for SavedStateRegistryOwner with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateRegistryOwner with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateRegistryOwner with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateRegistryOwner with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateRegistryOwner with Eq::{equal, not_equal}

///|
pub extend SavedStateRegistryOwner with Hash::{hash_combine, hash}

///|
pub extend SavedStateRegistryOwner with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateRegistryOwner with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateRegistryOwner",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateRegistryOwner with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateRegistryOwner {
  fn as_saved_state_registry_owner(Self) -> SavedStateRegistryOwner
}

///|
pub impl IsSavedStateRegistryOwner for SavedStateRegistryOwner with fn as_saved_state_registry_owner(
  self,
) {
  self
}

///|
pub extend SavedStateRegistryOwner with IsSavedStateRegistryOwner::{
  as_saved_state_registry_owner,
}
