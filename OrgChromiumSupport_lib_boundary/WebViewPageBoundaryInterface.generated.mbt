///|
/// java: org.chromium.support_lib_boundary.WebViewPageBoundaryInterface
/// shell: name only
pub struct WebViewPageBoundaryInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewPageBoundaryInterface with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewPageBoundaryInterface with fn from_jobject(
  obj,
) {
  WebViewPageBoundaryInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewPageBoundaryInterface with fn static_class_name() {
  Some(b"org/chromium/support_lib_boundary/WebViewPageBoundaryInterface")
}

///|
pub impl Eq for WebViewPageBoundaryInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewPageBoundaryInterface with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewPageBoundaryInterface with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewPageBoundaryInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewPageBoundaryInterface with Eq::{equal, not_equal}

///|
pub extend WebViewPageBoundaryInterface with Hash::{hash_combine, hash}

///|
pub extend WebViewPageBoundaryInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewPageBoundaryInterface with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewPageBoundaryInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewPageBoundaryInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewPageBoundaryInterface {
  fn as_web_view_page_boundary_interface(Self) -> WebViewPageBoundaryInterface
}

///|
pub impl IsWebViewPageBoundaryInterface for WebViewPageBoundaryInterface with fn as_web_view_page_boundary_interface(
  self,
) {
  self
}

///|
pub extend WebViewPageBoundaryInterface with IsWebViewPageBoundaryInterface::{
  as_web_view_page_boundary_interface,
}

///|
pub impl IsIsomorphicObjectBoundaryInterface for WebViewPageBoundaryInterface with fn as_isomorphic_object_boundary_interface(
  self,
) {
  IsomorphicObjectBoundaryInterface::from_jobject(self.0)
}

///|
pub extend WebViewPageBoundaryInterface with IsIsomorphicObjectBoundaryInterface::{
  as_isomorphic_object_boundary_interface,
}
