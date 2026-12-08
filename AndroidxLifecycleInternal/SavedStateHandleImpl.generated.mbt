///|
/// java: androidx.lifecycle.internal.SavedStateHandleImpl
/// shell: name only
pub struct SavedStateHandleImpl(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleImpl with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleImpl with fn from_jobject(
  obj,
) {
  SavedStateHandleImpl(obj)
}

///|
pub impl @JniRuntime.JavaObject for SavedStateHandleImpl with fn static_class_name() {
  Some(b"androidx/lifecycle/internal/SavedStateHandleImpl")
}

///|
pub impl Eq for SavedStateHandleImpl with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SavedStateHandleImpl with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SavedStateHandleImpl with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SavedStateHandleImpl with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SavedStateHandleImpl with Eq::{equal, not_equal}

///|
pub extend SavedStateHandleImpl with Hash::{hash_combine, hash}

///|
pub extend SavedStateHandleImpl with Show::{output, to_string}

///|
pub impl @debug.Debug for SavedStateHandleImpl with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SavedStateHandleImpl",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SavedStateHandleImpl with @debug.Debug::{to_repr}

///|
pub(open) trait IsSavedStateHandleImpl {
  fn as_saved_state_handle_impl(Self) -> SavedStateHandleImpl
}

///|
pub impl IsSavedStateHandleImpl for SavedStateHandleImpl with fn as_saved_state_handle_impl(
  self,
) {
  self
}

///|
pub extend SavedStateHandleImpl with IsSavedStateHandleImpl::{
  as_saved_state_handle_impl,
}
