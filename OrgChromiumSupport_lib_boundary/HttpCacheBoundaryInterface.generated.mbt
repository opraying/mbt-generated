///|
/// java: org.chromium.support_lib_boundary.HttpCacheBoundaryInterface
/// shell: name only
pub struct HttpCacheBoundaryInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HttpCacheBoundaryInterface with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HttpCacheBoundaryInterface with fn from_jobject(
  obj,
) {
  HttpCacheBoundaryInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for HttpCacheBoundaryInterface with fn static_class_name() {
  Some(b"org/chromium/support_lib_boundary/HttpCacheBoundaryInterface")
}

///|
pub impl Eq for HttpCacheBoundaryInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HttpCacheBoundaryInterface with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HttpCacheBoundaryInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HttpCacheBoundaryInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HttpCacheBoundaryInterface with Eq::{equal, not_equal}

///|
pub extend HttpCacheBoundaryInterface with Hash::{hash_combine, hash}

///|
pub extend HttpCacheBoundaryInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for HttpCacheBoundaryInterface with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HttpCacheBoundaryInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HttpCacheBoundaryInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsHttpCacheBoundaryInterface {
  fn as_http_cache_boundary_interface(Self) -> HttpCacheBoundaryInterface
}

///|
pub impl IsHttpCacheBoundaryInterface for HttpCacheBoundaryInterface with fn as_http_cache_boundary_interface(
  self,
) {
  self
}

///|
pub extend HttpCacheBoundaryInterface with IsHttpCacheBoundaryInterface::{
  as_http_cache_boundary_interface,
}
