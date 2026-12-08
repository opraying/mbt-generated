///|
/// java: javax.security.cert.Certificate
/// shell: name only
pub struct Certificate(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Certificate with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Certificate with fn from_jobject(obj) {
  Certificate(obj)
}

///|
pub impl @JniRuntime.JavaObject for Certificate with fn static_class_name() {
  Some(b"javax/security/cert/Certificate")
}

///|
pub impl Eq for Certificate with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Certificate with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Certificate with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Certificate with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Certificate with Eq::{equal, not_equal}

///|
pub extend Certificate with Hash::{hash_combine, hash}

///|
pub extend Certificate with Show::{output, to_string}

///|
pub impl @debug.Debug for Certificate with fn to_repr(self) {
  @debug.Repr::opaque_("Certificate", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Certificate with @debug.Debug::{to_repr}

///|
pub(open) trait IsCertificate {
  fn as_certificate(Self) -> Certificate
}

///|
pub impl IsCertificate for Certificate with fn as_certificate(self) {
  self
}

///|
pub extend Certificate with IsCertificate::{as_certificate}
