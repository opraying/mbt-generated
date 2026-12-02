/// java: androidx.webkit.internal.WebViewProviderFactory
/// shell: name only
pub struct WebViewProviderFactory(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for WebViewProviderFactory with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for WebViewProviderFactory with from_jobject(obj) {
  WebViewProviderFactory(obj)
}

pub impl @JniRuntime.JavaObject for WebViewProviderFactory with static_class_name() {
  Some(b"androidx/webkit/internal/WebViewProviderFactory")
}

pub impl Eq for WebViewProviderFactory with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for WebViewProviderFactory with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for WebViewProviderFactory with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend WebViewProviderFactory with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend WebViewProviderFactory with Eq::{equal, not_equal}

pub extend WebViewProviderFactory with Hash::{hash_combine, hash}

pub extend WebViewProviderFactory with Show::{output, to_string}

pub impl @debug.Debug for WebViewProviderFactory with to_repr(self) {
  @debug.Repr::opaque_("WebViewProviderFactory", @debug.Repr::literal(self.0.to_string()))
}

pub extend WebViewProviderFactory with @debug.Debug::{to_repr}

pub(open) trait IsWebViewProviderFactory {
  as_web_view_provider_factory(Self) -> WebViewProviderFactory
}

pub impl IsWebViewProviderFactory for WebViewProviderFactory with as_web_view_provider_factory(self) {
  self
}

pub extend WebViewProviderFactory with IsWebViewProviderFactory::{as_web_view_provider_factory}

