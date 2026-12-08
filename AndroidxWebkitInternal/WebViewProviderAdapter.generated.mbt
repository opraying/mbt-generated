///|
/// java: androidx.webkit.internal.WebViewProviderAdapter
/// shell: name only
pub struct WebViewProviderAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebViewProviderAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebViewProviderAdapter with fn from_jobject(
  obj,
) {
  WebViewProviderAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebViewProviderAdapter with fn static_class_name() {
  Some(b"androidx/webkit/internal/WebViewProviderAdapter")
}

///|
pub impl Eq for WebViewProviderAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebViewProviderAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebViewProviderAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewProviderAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewProviderAdapter with Eq::{equal, not_equal}

///|
pub extend WebViewProviderAdapter with Hash::{hash_combine, hash}

///|
pub extend WebViewProviderAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for WebViewProviderAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebViewProviderAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewProviderAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewProviderAdapter {
  fn as_web_view_provider_adapter(Self) -> WebViewProviderAdapter
}

///|
pub impl IsWebViewProviderAdapter for WebViewProviderAdapter with fn as_web_view_provider_adapter(
  self,
) {
  self
}

///|
pub extend WebViewProviderAdapter with IsWebViewProviderAdapter::{
  as_web_view_provider_adapter,
}
