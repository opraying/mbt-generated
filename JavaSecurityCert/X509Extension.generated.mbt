///|
/// java: java.security.cert.X509Extension
/// shell: name only
pub struct X509Extension(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for X509Extension with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for X509Extension with fn from_jobject(obj) {
  X509Extension(obj)
}

///|
pub impl @JniRuntime.JavaObject for X509Extension with fn static_class_name() {
  Some(b"java/security/cert/X509Extension")
}

///|
pub impl Eq for X509Extension with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for X509Extension with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for X509Extension with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend X509Extension with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend X509Extension with Eq::{equal, not_equal}

///|
pub extend X509Extension with Hash::{hash_combine, hash}

///|
pub extend X509Extension with Show::{output, to_string}

///|
pub impl @debug.Debug for X509Extension with fn to_repr(self) {
  @debug.Repr::opaque_(
    "X509Extension",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend X509Extension with @debug.Debug::{to_repr}

///|
pub(open) trait IsX509Extension {
  fn as_x509extension(Self) -> X509Extension
}

///|
pub impl IsX509Extension for X509Extension with fn as_x509extension(self) {
  self
}

///|
pub extend X509Extension with IsX509Extension::{as_x509extension}
