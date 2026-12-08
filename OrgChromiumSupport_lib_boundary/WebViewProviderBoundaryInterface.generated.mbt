///|
/// java: org.chromium.support_lib_boundary.WebViewProviderBoundaryInterface
/// shell: name only
pub struct WebViewProviderBoundaryInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewProviderBoundaryInterface with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewProviderBoundaryInterface with fn from_jobject(
  obj,
) {
  WebViewProviderBoundaryInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewProviderBoundaryInterface with fn static_class_name() {
  Some(b"org/chromium/support_lib_boundary/WebViewProviderBoundaryInterface")
}

///|
pub impl Eq for WebViewProviderBoundaryInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewProviderBoundaryInterface with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewProviderBoundaryInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewProviderBoundaryInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewProviderBoundaryInterface with Eq::{equal, not_equal}

///|
pub extend WebViewProviderBoundaryInterface with Hash::{hash_combine, hash}

///|
pub extend WebViewProviderBoundaryInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewProviderBoundaryInterface with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewProviderBoundaryInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewProviderBoundaryInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewProviderBoundaryInterface {
  fn as_web_view_provider_boundary_interface(Self) -> WebViewProviderBoundaryInterface
}

///|
pub impl IsWebViewProviderBoundaryInterface for WebViewProviderBoundaryInterface with fn as_web_view_provider_boundary_interface(
  self,
) {
  self
}

///|
pub extend WebViewProviderBoundaryInterface with IsWebViewProviderBoundaryInterface::{
  as_web_view_provider_boundary_interface,
}
