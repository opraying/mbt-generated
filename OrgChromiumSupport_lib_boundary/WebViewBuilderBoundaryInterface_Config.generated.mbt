/// java: org.chromium.support_lib_boundary.WebViewBuilderBoundaryInterface$Config
/// shell: name only
pub struct WebViewBuilderBoundaryInterface_Config(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WebViewBuilderBoundaryInterface_Config with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WebViewBuilderBoundaryInterface_Config with from_jobject(obj) {
  WebViewBuilderBoundaryInterface_Config(obj)
}

pub impl @JniRuntime.JavaObject for WebViewBuilderBoundaryInterface_Config with static_class_name() {
  Some(b"org/chromium/support_lib_boundary/WebViewBuilderBoundaryInterface$Config")
}

pub impl Eq for WebViewBuilderBoundaryInterface_Config with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WebViewBuilderBoundaryInterface_Config with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WebViewBuilderBoundaryInterface_Config with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WebViewBuilderBoundaryInterface_Config with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WebViewBuilderBoundaryInterface_Config with Eq::{equal, not_equal}

pub extend WebViewBuilderBoundaryInterface_Config with Hash::{hash_combine, hash}

pub extend WebViewBuilderBoundaryInterface_Config with Show::{output, to_string}

pub impl @debug.Debug for WebViewBuilderBoundaryInterface_Config with to_repr(self) {
  @debug.Repr::opaque_("WebViewBuilderBoundaryInterface_Config", @debug.Repr::literal(self.0.to_string()))
}

pub extend WebViewBuilderBoundaryInterface_Config with @debug.Debug::{to_repr}

pub(open) trait IsWebViewBuilderBoundaryInterface_Config {
  as_web_view_builder_boundary_interface_config(Self) -> WebViewBuilderBoundaryInterface_Config
}

pub impl IsWebViewBuilderBoundaryInterface_Config for WebViewBuilderBoundaryInterface_Config with as_web_view_builder_boundary_interface_config(self) {
  self
}

pub extend WebViewBuilderBoundaryInterface_Config with IsWebViewBuilderBoundaryInterface_Config::{as_web_view_builder_boundary_interface_config}

