///|
/// java: androidx.lifecycle.viewmodel.internal.SynchronizedObject
/// shell: name only
pub struct SynchronizedObject(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SynchronizedObject with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SynchronizedObject with fn from_jobject(obj) {
  SynchronizedObject(obj)
}

///|
pub impl @JniRuntime.JavaObject for SynchronizedObject with fn static_class_name() {
  Some(b"androidx/lifecycle/viewmodel/internal/SynchronizedObject")
}

///|
pub impl Eq for SynchronizedObject with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SynchronizedObject with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SynchronizedObject with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SynchronizedObject with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SynchronizedObject with Eq::{equal, not_equal}

///|
pub extend SynchronizedObject with Hash::{hash_combine, hash}

///|
pub extend SynchronizedObject with Show::{output, to_string}

///|
pub impl @debug.Debug for SynchronizedObject with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SynchronizedObject",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SynchronizedObject with @debug.Debug::{to_repr}

///|
pub(open) trait IsSynchronizedObject {
  fn as_synchronized_object(Self) -> SynchronizedObject
}

///|
pub impl IsSynchronizedObject for SynchronizedObject with fn as_synchronized_object(
  self,
) {
  self
}

///|
pub extend SynchronizedObject with IsSynchronizedObject::{
  as_synchronized_object,
}
