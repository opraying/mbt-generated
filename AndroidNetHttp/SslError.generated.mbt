///|
/// java: android.net.http.SslError
/// shell: name only
pub struct SslError(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SslError with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SslError with fn from_jobject(obj) {
  SslError(obj)
}

///|
pub impl @JniRuntime.JavaObject for SslError with fn static_class_name() {
  Some(b"android/net/http/SslError")
}

///|
pub impl Eq for SslError with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SslError with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SslError with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SslError with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SslError with Eq::{equal, not_equal}

///|
pub extend SslError with Hash::{hash_combine, hash}

///|
pub extend SslError with Show::{output, to_string}

///|
pub impl @debug.Debug for SslError with fn to_repr(self) {
  @debug.Repr::opaque_("SslError", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SslError with @debug.Debug::{to_repr}

///|
pub(open) trait IsSslError {
  fn as_ssl_error(Self) -> SslError
}

///|
pub impl IsSslError for SslError with fn as_ssl_error(self) {
  self
}

///|
pub extend SslError with IsSslError::{as_ssl_error}
