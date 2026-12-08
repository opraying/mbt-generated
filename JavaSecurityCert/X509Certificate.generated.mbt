///|
/// java: java.security.cert.X509Certificate
/// shell: name only
pub struct X509Certificate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for X509Certificate with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for X509Certificate with fn from_jobject(obj) {
  X509Certificate(obj)
}

///|
pub impl @JniRuntime.JavaObject for X509Certificate with fn static_class_name() {
  Some(b"java/security/cert/X509Certificate")
}

///|
pub impl Eq for X509Certificate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for X509Certificate with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for X509Certificate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend X509Certificate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend X509Certificate with Eq::{equal, not_equal}

///|
pub extend X509Certificate with Hash::{hash_combine, hash}

///|
pub extend X509Certificate with Show::{output, to_string}

///|
pub impl @debug.Debug for X509Certificate with fn to_repr(self) {
  @debug.Repr::opaque_(
    "X509Certificate",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend X509Certificate with @debug.Debug::{to_repr}

///|
pub(open) trait IsX509Certificate {
  fn as_x509certificate(Self) -> X509Certificate
}

///|
pub impl IsX509Certificate for X509Certificate with fn as_x509certificate(self) {
  self
}

///|
pub extend X509Certificate with IsX509Certificate::{as_x509certificate}

///|
pub impl IsCertificate for X509Certificate with fn as_certificate(self) {
  Certificate::from_jobject(self.0)
}

///|
pub extend X509Certificate with IsCertificate::{as_certificate}

///|
pub impl IsX509Extension for X509Certificate with fn as_x509extension(self) {
  X509Extension::from_jobject(self.0)
}

///|
pub extend X509Certificate with IsX509Extension::{as_x509extension}
