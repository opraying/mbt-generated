///|
/// java: androidx.lifecycle.viewmodel.CreationExtras$Empty
/// shell: name only
pub struct CreationExtras_Empty(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CreationExtras_Empty with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CreationExtras_Empty with fn from_jobject(
  obj,
) {
  CreationExtras_Empty(obj)
}

///|
pub impl @JniRuntime.JavaObject for CreationExtras_Empty with fn static_class_name() {
  Some(b"androidx/lifecycle/viewmodel/CreationExtras$Empty")
}

///|
pub impl Eq for CreationExtras_Empty with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CreationExtras_Empty with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CreationExtras_Empty with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CreationExtras_Empty with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CreationExtras_Empty with Eq::{equal, not_equal}

///|
pub extend CreationExtras_Empty with Hash::{hash_combine, hash}

///|
pub extend CreationExtras_Empty with Show::{output, to_string}

///|
pub impl @debug.Debug for CreationExtras_Empty with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CreationExtras_Empty",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CreationExtras_Empty with @debug.Debug::{to_repr}

///|
pub(open) trait IsCreationExtras_Empty {
  fn as_creation_extras_empty(Self) -> CreationExtras_Empty
}

///|
pub impl IsCreationExtras_Empty for CreationExtras_Empty with fn as_creation_extras_empty(
  self,
) {
  self
}

///|
pub extend CreationExtras_Empty with IsCreationExtras_Empty::{
  as_creation_extras_empty,
}

///|
pub impl IsCreationExtras for CreationExtras_Empty with fn as_creation_extras(
  self,
) {
  CreationExtras::from_jobject(self.0)
}

///|
pub extend CreationExtras_Empty with IsCreationExtras::{as_creation_extras}
