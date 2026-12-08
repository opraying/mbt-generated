///|
/// java: androidx.savedstate.SavedStateRegistry
/// shell: name only
pub struct SavedStateRegistry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistry with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistry with fn from_jobject(obj) {
  SavedStateRegistry(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateRegistry with fn static_class_name() {
  Some(b"androidx/savedstate/SavedStateRegistry")
}

///|
pub impl Eq for SavedStateRegistry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateRegistry with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateRegistry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateRegistry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateRegistry with Eq::{equal, not_equal}

///|
pub extend SavedStateRegistry with Hash::{hash_combine, hash}

///|
pub extend SavedStateRegistry with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateRegistry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateRegistry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateRegistry with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateRegistry {
  fn as_saved_state_registry(Self) -> SavedStateRegistry
}

///|
pub impl IsSavedStateRegistry for SavedStateRegistry with fn as_saved_state_registry(
  self,
) {
  self
}

///|
pub extend SavedStateRegistry with IsSavedStateRegistry::{
  as_saved_state_registry,
}
