///|
/// java: javax.security.auth.x500.X500Principal
/// shell: name only
pub struct X500Principal(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for X500Principal with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for X500Principal with fn from_jobject(obj) {
  X500Principal(obj)
}

///|
pub impl @JniRuntime.JavaObject for X500Principal with fn static_class_name() {
  Some(b"javax/security/auth/x500/X500Principal")
}

///|
pub impl Eq for X500Principal with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for X500Principal with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for X500Principal with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend X500Principal with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend X500Principal with Eq::{equal, not_equal}

///|
pub extend X500Principal with Hash::{hash_combine, hash}

///|
pub extend X500Principal with Show::{output, to_string}

///|
pub impl @debug.Debug for X500Principal with fn to_repr(self) {
  @debug.Repr::opaque_(
    "X500Principal",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend X500Principal with @debug.Debug::{to_repr}

///|
pub(open) trait IsX500Principal {
  fn as_x500principal(Self) -> X500Principal
}

///|
pub impl IsX500Principal for X500Principal with fn as_x500principal(self) {
  self
}

///|
pub extend X500Principal with IsX500Principal::{as_x500principal}
