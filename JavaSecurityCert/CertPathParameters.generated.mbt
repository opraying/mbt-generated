///|
/// java: java.security.cert.CertPathParameters
/// shell: name only
pub struct CertPathParameters(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CertPathParameters with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CertPathParameters with fn from_jobject(obj) {
  CertPathParameters(obj)
}

///|
pub impl @JniRuntime.JavaObject for CertPathParameters with fn static_class_name() {
  Some(b"java/security/cert/CertPathParameters")
}

///|
pub impl Eq for CertPathParameters with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CertPathParameters with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CertPathParameters with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CertPathParameters with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CertPathParameters with Eq::{equal, not_equal}

///|
pub extend CertPathParameters with Hash::{hash_combine, hash}

///|
pub extend CertPathParameters with Show::{output, to_string}

///|
pub impl @debug.Debug for CertPathParameters with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CertPathParameters",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CertPathParameters with @debug.Debug::{to_repr}

///|
pub(open) trait IsCertPathParameters {
  fn as_cert_path_parameters(Self) -> CertPathParameters
}

///|
pub impl IsCertPathParameters for CertPathParameters with fn as_cert_path_parameters(
  self,
) {
  self
}

///|
pub extend CertPathParameters with IsCertPathParameters::{
  as_cert_path_parameters,
}
