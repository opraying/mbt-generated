///|
/// java: androidx.lifecycle.viewmodel.CreationExtras$Key
/// shell: name only
pub struct CreationExtras_Key[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for CreationExtras_Key[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for CreationExtras_Key[T] with fn from_jobject(
  obj,
) {
  CreationExtras_Key(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for CreationExtras_Key[T] with fn static_class_name() {
  Some(b"androidx/lifecycle/viewmodel/CreationExtras$Key")
}

///|
pub impl[T] Eq for CreationExtras_Key[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for CreationExtras_Key[T] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for CreationExtras_Key[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CreationExtras_Key with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CreationExtras_Key with Eq::{equal, not_equal}

///|
pub extend CreationExtras_Key with Hash::{hash_combine, hash}

///|
pub extend CreationExtras_Key with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for CreationExtras_Key[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CreationExtras_Key",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CreationExtras_Key with @debug.Debug::{to_repr}

///|
pub(open) trait IsCreationExtras_Key {
  fn as_creation_extras_key(Self) -> CreationExtras_Key[@JniRuntime.JObject]
}

///|
pub impl[T] IsCreationExtras_Key for CreationExtras_Key[T] with fn as_creation_extras_key(
  self,
) {
  CreationExtras_Key::from_jobject(self.0)
}

///|
pub extend CreationExtras_Key with IsCreationExtras_Key::{
  as_creation_extras_key,
}
