///|
/// java: androidx.savedstate.SavedStateRegistryController
/// shell: name only
pub struct SavedStateRegistryController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistryController with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistryController with fn from_jobject(
  obj,
) {
  SavedStateRegistryController(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistryController with fn static_class_name() {
  Some(b"androidx/savedstate/SavedStateRegistryController")
}

///|
pub impl Eq for SavedStateRegistryController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateRegistryController with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateRegistryController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateRegistryController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateRegistryController with Eq::{equal, not_equal}

///|
pub extend SavedStateRegistryController with Hash::{hash_combine, hash}

///|
pub extend SavedStateRegistryController with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateRegistryController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateRegistryController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateRegistryController with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateRegistryController {
  fn as_saved_state_registry_controller(Self) -> SavedStateRegistryController
}

///|
pub impl IsSavedStateRegistryController for SavedStateRegistryController with fn as_saved_state_registry_controller(
  self,
) {
  self
}

///|
pub extend SavedStateRegistryController with IsSavedStateRegistryController::{
  as_saved_state_registry_controller,
}
