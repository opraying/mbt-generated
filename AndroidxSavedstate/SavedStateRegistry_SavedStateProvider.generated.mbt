///|
/// java: androidx.savedstate.SavedStateRegistry$SavedStateProvider
/// shell: name only
pub struct SavedStateRegistry_SavedStateProvider(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistry_SavedStateProvider with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistry_SavedStateProvider with fn from_jobject(
  obj,
) {
  SavedStateRegistry_SavedStateProvider(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistry_SavedStateProvider with fn static_class_name() {
  Some(b"androidx/savedstate/SavedStateRegistry$SavedStateProvider")
}

///|
pub impl Eq for SavedStateRegistry_SavedStateProvider with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateRegistry_SavedStateProvider with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateRegistry_SavedStateProvider with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateRegistry_SavedStateProvider with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateRegistry_SavedStateProvider with Eq::{equal, not_equal}

///|
pub extend SavedStateRegistry_SavedStateProvider with Hash::{hash_combine, hash}

///|
pub extend SavedStateRegistry_SavedStateProvider with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateRegistry_SavedStateProvider with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SavedStateRegistry_SavedStateProvider",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateRegistry_SavedStateProvider with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateRegistry_SavedStateProvider {
  fn as_saved_state_registry_saved_state_provider(Self) -> SavedStateRegistry_SavedStateProvider
}

///|
pub impl IsSavedStateRegistry_SavedStateProvider for SavedStateRegistry_SavedStateProvider with fn as_saved_state_registry_saved_state_provider(
  self,
) {
  self
}

///|
pub extend SavedStateRegistry_SavedStateProvider with IsSavedStateRegistry_SavedStateProvider::{
  as_saved_state_registry_saved_state_provider,
}
