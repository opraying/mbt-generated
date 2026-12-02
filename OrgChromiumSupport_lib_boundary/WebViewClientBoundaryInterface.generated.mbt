/// java: org.chromium.support_lib_boundary.WebViewClientBoundaryInterface
/// shell: name only
pub struct WebViewClientBoundaryInterface(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WebViewClientBoundaryInterface with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WebViewClientBoundaryInterface with from_jobject(obj) {
  WebViewClientBoundaryInterface(obj)
}

pub impl @JniRuntime.JavaObject for WebViewClientBoundaryInterface with static_class_name() {
  Some(b"org/chromium/support_lib_boundary/WebViewClientBoundaryInterface")
}

pub impl Eq for WebViewClientBoundaryInterface with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WebViewClientBoundaryInterface with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WebViewClientBoundaryInterface with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WebViewClientBoundaryInterface with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WebViewClientBoundaryInterface with Eq::{equal, not_equal}

pub extend WebViewClientBoundaryInterface with Hash::{hash_combine, hash}

pub extend WebViewClientBoundaryInterface with Show::{output, to_string}

pub impl @debug.Debug for WebViewClientBoundaryInterface with to_repr(self) {
  @debug.Repr::opaque_("WebViewClientBoundaryInterface", @debug.Repr::literal(self.0.to_string()))
}

pub extend WebViewClientBoundaryInterface with @debug.Debug::{to_repr}

pub(open) trait IsWebViewClientBoundaryInterface {
  as_web_view_client_boundary_interface(Self) -> WebViewClientBoundaryInterface
}

pub impl IsWebViewClientBoundaryInterface for WebViewClientBoundaryInterface with as_web_view_client_boundary_interface(self) {
  self
}

pub extend WebViewClientBoundaryInterface with IsWebViewClientBoundaryInterface::{as_web_view_client_boundary_interface}

pub impl IsFeatureFlagHolderBoundaryInterface for WebViewClientBoundaryInterface with as_feature_flag_holder_boundary_interface(self) {
  FeatureFlagHolderBoundaryInterface::from_jobject(self.0)
}

pub extend WebViewClientBoundaryInterface with IsFeatureFlagHolderBoundaryInterface::{as_feature_flag_holder_boundary_interface}

