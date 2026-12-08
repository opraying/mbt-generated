///|
/// java: java.security.cert.CertPath
/// shell: name only
pub struct CertPath(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CertPath with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CertPath with fn from_jobject(obj) {
  CertPath(obj)
}

///|
pub impl @JniRuntime.JavaObject for CertPath with fn static_class_name() {
  Some(b"java/security/cert/CertPath")
}

///|
pub impl Eq for CertPath with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CertPath with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CertPath with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CertPath with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CertPath with Eq::{equal, not_equal}

///|
pub extend CertPath with Hash::{hash_combine, hash}

///|
pub extend CertPath with Show::{output, to_string}

///|
pub impl @debug.Debug for CertPath with fn to_repr(self) {
  @debug.Repr::opaque_("CertPath", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend CertPath with @debug.Debug::{to_repr}

///|
pub(open) trait IsCertPath {
  fn as_cert_path(Self) -> CertPath
}

///|
pub impl IsCertPath for CertPath with fn as_cert_path(self) {
  self
}

///|
pub extend CertPath with IsCertPath::{as_cert_path}
