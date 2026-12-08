///|
/// Opaque token representing the identity of an incoming IPC.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/content/ContentProvider.CallingIdentity>
/// java: android.content.ContentProvider$CallingIdentity
pub struct ContentProvider_CallingIdentity(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ContentProvider_CallingIdentity with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ContentProvider_CallingIdentity with fn from_jobject(
  obj,
) {
  ContentProvider_CallingIdentity(obj)
}

///|
pub impl @JniRuntime.JavaObject for ContentProvider_CallingIdentity with fn static_class_name() {
  Some(b"android/content/ContentProvider$CallingIdentity")
}

///|
pub impl Eq for ContentProvider_CallingIdentity with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ContentProvider_CallingIdentity with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ContentProvider_CallingIdentity with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ContentProvider_CallingIdentity with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ContentProvider_CallingIdentity with Eq::{equal, not_equal}

///|
pub extend ContentProvider_CallingIdentity with Hash::{hash_combine, hash}

///|
pub extend ContentProvider_CallingIdentity with Show::{output, to_string}

///|
pub impl @debug.Debug for ContentProvider_CallingIdentity with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ContentProvider_CallingIdentity",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ContentProvider_CallingIdentity with @debug.Debug::{to_repr}

///|
pub(open) trait IsContentProvider_CallingIdentity {
  fn as_content_provider_calling_identity(Self) -> ContentProvider_CallingIdentity
}

///|
pub impl IsContentProvider_CallingIdentity for ContentProvider_CallingIdentity with fn as_content_provider_calling_identity(
  self,
) {
  self
}

///|
pub extend ContentProvider_CallingIdentity with IsContentProvider_CallingIdentity::{
  as_content_provider_calling_identity,
}

///|
pub impl @JavaLang.IsObject for ContentProvider_CallingIdentity with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ContentProvider_CallingIdentity with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] ContentProvider_CallingIdentity::cast(
  obj : T,
) -> ContentProvider_CallingIdentity? {
  @JniRuntime.cast(obj.as_jobject())
}
