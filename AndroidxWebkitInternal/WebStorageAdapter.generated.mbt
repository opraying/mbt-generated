///|
/// java: androidx.webkit.internal.WebStorageAdapter
/// shell: name only
pub struct WebStorageAdapter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebStorageAdapter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebStorageAdapter with fn from_jobject(obj) {
  WebStorageAdapter(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebStorageAdapter with fn static_class_name() {
  Some(b"androidx/webkit/internal/WebStorageAdapter")
}

///|
pub impl Eq for WebStorageAdapter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebStorageAdapter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebStorageAdapter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebStorageAdapter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebStorageAdapter with Eq::{equal, not_equal}

///|
pub extend WebStorageAdapter with Hash::{hash_combine, hash}

///|
pub extend WebStorageAdapter with Show::{output, to_string}

///|
pub impl @debug.Debug for WebStorageAdapter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebStorageAdapter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebStorageAdapter with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebStorageAdapter {
  fn as_web_storage_adapter(Self) -> WebStorageAdapter
}

///|
pub impl IsWebStorageAdapter for WebStorageAdapter with fn as_web_storage_adapter(
  self,
) {
  self
}

///|
pub extend WebStorageAdapter with IsWebStorageAdapter::{as_web_storage_adapter}
