/// java: android.net.http.SslCertificate
/// shell: name only
pub struct SslCertificate(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for SslCertificate with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for SslCertificate with from_jobject(obj) {
  SslCertificate(obj)
}

pub impl @JniRuntime.JavaObject for SslCertificate with static_class_name() {
  Some(b"android/net/http/SslCertificate")
}

pub impl Eq for SslCertificate with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for SslCertificate with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for SslCertificate with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend SslCertificate with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend SslCertificate with Eq::{equal, not_equal}

pub extend SslCertificate with Hash::{hash_combine, hash}

pub extend SslCertificate with Show::{output, to_string}

pub impl @debug.Debug for SslCertificate with to_repr(self) {
  @debug.Repr::opaque_("SslCertificate", @debug.Repr::literal(self.0.to_string()))
}

pub extend SslCertificate with @debug.Debug::{to_repr}

pub(open) trait IsSslCertificate {
  as_ssl_certificate(Self) -> SslCertificate
}

pub impl IsSslCertificate for SslCertificate with as_ssl_certificate(self) {
  self
}

pub extend SslCertificate with IsSslCertificate::{as_ssl_certificate}

