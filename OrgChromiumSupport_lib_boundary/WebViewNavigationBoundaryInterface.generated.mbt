///|
/// java: org.chromium.support_lib_boundary.WebViewNavigationBoundaryInterface
/// shell: name only
pub struct WebViewNavigationBoundaryInterface(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewNavigationBoundaryInterface with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewNavigationBoundaryInterface with fn from_jobject(
  obj,
) {
  WebViewNavigationBoundaryInterface(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewNavigationBoundaryInterface with fn static_class_name() {
  Some(b"org/chromium/support_lib_boundary/WebViewNavigationBoundaryInterface")
}

///|
pub impl Eq for WebViewNavigationBoundaryInterface with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewNavigationBoundaryInterface with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewNavigationBoundaryInterface with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewNavigationBoundaryInterface with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewNavigationBoundaryInterface with Eq::{equal, not_equal}

///|
pub extend WebViewNavigationBoundaryInterface with Hash::{hash_combine, hash}

///|
pub extend WebViewNavigationBoundaryInterface with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewNavigationBoundaryInterface with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewNavigationBoundaryInterface",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewNavigationBoundaryInterface with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewNavigationBoundaryInterface {
  fn as_web_view_navigation_boundary_interface(Self) -> WebViewNavigationBoundaryInterface
}

///|
pub impl IsWebViewNavigationBoundaryInterface for WebViewNavigationBoundaryInterface with fn as_web_view_navigation_boundary_interface(
  self,
) {
  self
}

///|
pub extend WebViewNavigationBoundaryInterface with IsWebViewNavigationBoundaryInterface::{
  as_web_view_navigation_boundary_interface,
}

///|
pub impl IsIsomorphicObjectBoundaryInterface for WebViewNavigationBoundaryInterface with fn as_isomorphic_object_boundary_interface(
  self,
) {
  IsomorphicObjectBoundaryInterface::from_jobject(self.0)
}

///|
pub extend WebViewNavigationBoundaryInterface with IsIsomorphicObjectBoundaryInterface::{
  as_isomorphic_object_boundary_interface,
}
