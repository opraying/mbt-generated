///|
/// java: javax.security.auth.Destroyable
/// shell: name only
pub struct Destroyable(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Destroyable with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Destroyable with fn from_jobject(obj) {
  Destroyable(obj)
}

///|
pub impl @JniRuntime.JavaObject for Destroyable with fn static_class_name() {
  Some(b"javax/security/auth/Destroyable")
}

///|
pub impl Eq for Destroyable with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Destroyable with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Destroyable with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Destroyable with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Destroyable with Eq::{equal, not_equal}

///|
pub extend Destroyable with Hash::{hash_combine, hash}

///|
pub extend Destroyable with Show::{output, to_string}

///|
pub impl @debug.Debug for Destroyable with fn to_repr(self) {
  @debug.Repr::opaque_("Destroyable", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Destroyable with @debug.Debug::{to_repr}

///|
pub(open) trait IsDestroyable {
  fn as_destroyable(Self) -> Destroyable
}

///|
pub impl IsDestroyable for Destroyable with fn as_destroyable(self) {
  self
}

///|
pub extend Destroyable with IsDestroyable::{as_destroyable}
