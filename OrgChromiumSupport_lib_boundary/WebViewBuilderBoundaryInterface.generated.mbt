///|
/// java: org.chromium.support_lib_boundary.WebViewBuilderBoundaryInterface
/// shell: name only
pub struct WebViewBuilderBoundaryInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewBuilderBoundaryInterface with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewBuilderBoundaryInterface with fn from_jobject(
  obj,
) {
  WebViewBuilderBoundaryInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewBuilderBoundaryInterface with fn static_class_name() {
  Some(b"org/chromium/support_lib_boundary/WebViewBuilderBoundaryInterface")
}

///|
pub impl Eq for WebViewBuilderBoundaryInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewBuilderBoundaryInterface with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewBuilderBoundaryInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewBuilderBoundaryInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewBuilderBoundaryInterface with Eq::{equal, not_equal}

///|
pub extend WebViewBuilderBoundaryInterface with Hash::{hash_combine, hash}

///|
pub extend WebViewBuilderBoundaryInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewBuilderBoundaryInterface with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewBuilderBoundaryInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewBuilderBoundaryInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewBuilderBoundaryInterface {
  fn as_web_view_builder_boundary_interface(Self) -> WebViewBuilderBoundaryInterface
}

///|
pub impl IsWebViewBuilderBoundaryInterface for WebViewBuilderBoundaryInterface with fn as_web_view_builder_boundary_interface(
  self,
) {
  self
}

///|
pub extend WebViewBuilderBoundaryInterface with IsWebViewBuilderBoundaryInterface::{
  as_web_view_builder_boundary_interface,
}
