///|
/// java: androidx.webkit.internal.WebResourceRequestAdapter
/// shell: name only
pub struct WebResourceRequestAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebResourceRequestAdapter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebResourceRequestAdapter with fn from_jobject(
  obj,
) {
  WebResourceRequestAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebResourceRequestAdapter with fn static_class_name() {
  Some(b"androidx/webkit/internal/WebResourceRequestAdapter")
}

///|
pub impl Eq for WebResourceRequestAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebResourceRequestAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebResourceRequestAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebResourceRequestAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebResourceRequestAdapter with Eq::{equal, not_equal}

///|
pub extend WebResourceRequestAdapter with Hash::{hash_combine, hash}

///|
pub extend WebResourceRequestAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for WebResourceRequestAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebResourceRequestAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebResourceRequestAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebResourceRequestAdapter {
  fn as_web_resource_request_adapter(Self) -> WebResourceRequestAdapter
}

///|
pub impl IsWebResourceRequestAdapter for WebResourceRequestAdapter with fn as_web_resource_request_adapter(
  self,
) {
  self
}

///|
pub extend WebResourceRequestAdapter with IsWebResourceRequestAdapter::{
  as_web_resource_request_adapter,
}
