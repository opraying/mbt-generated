///|
/// java: androidx.lifecycle.viewmodel.CreationExtras
/// shell: name only
pub struct CreationExtras(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CreationExtras with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CreationExtras with fn from_jobject(obj) {
  CreationExtras(obj)
}

///|
pub impl @JniRuntime.JavaObject for CreationExtras with fn static_class_name() {
  Some(b"androidx/lifecycle/viewmodel/CreationExtras")
}

///|
pub impl Eq for CreationExtras with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CreationExtras with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CreationExtras with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CreationExtras with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CreationExtras with Eq::{equal, not_equal}

///|
pub extend CreationExtras with Hash::{hash_combine, hash}

///|
pub extend CreationExtras with Show::{output, to_string}

///|
pub impl @debug.Debug for CreationExtras with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CreationExtras",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CreationExtras with @debug.Debug::{to_repr}

///|
pub(open) trait IsCreationExtras {
  fn as_creation_extras(Self) -> CreationExtras
}

///|
pub impl IsCreationExtras for CreationExtras with fn as_creation_extras(self) {
  self
}

///|
pub extend CreationExtras with IsCreationExtras::{as_creation_extras}
