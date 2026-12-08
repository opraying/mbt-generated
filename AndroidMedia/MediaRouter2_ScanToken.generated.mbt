///|
/// Represents an active scan request registered in the system.
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRouter2.ScanToken>
/// java: android.media.MediaRouter2$ScanToken
pub struct MediaRouter2_ScanToken(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ScanToken with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ScanToken with fn from_jobject(
  obj,
) {
  MediaRouter2_ScanToken(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRouter2_ScanToken with fn static_class_name() {
  Some(b"android/media/MediaRouter2$ScanToken")
}

///|
pub impl Eq for MediaRouter2_ScanToken with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRouter2_ScanToken with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRouter2_ScanToken with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRouter2_ScanToken with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRouter2_ScanToken with Eq::{equal, not_equal}

///|
pub extend MediaRouter2_ScanToken with Hash::{hash_combine, hash}

///|
pub extend MediaRouter2_ScanToken with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRouter2_ScanToken with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRouter2_ScanToken",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRouter2_ScanToken with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRouter2_ScanToken {
  fn as_media_router2_scan_token(Self) -> MediaRouter2_ScanToken
}

///|
pub impl IsMediaRouter2_ScanToken for MediaRouter2_ScanToken with fn as_media_router2_scan_token(
  self,
) {
  self
}

///|
pub extend MediaRouter2_ScanToken with IsMediaRouter2_ScanToken::{
  as_media_router2_scan_token,
}

///|
pub impl @JavaLang.IsObject for MediaRouter2_ScanToken with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRouter2_ScanToken with @JavaLang.IsObject::{as_object}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRouter2_ScanToken::cast(
  obj : T,
) -> MediaRouter2_ScanToken? {
  @JniRuntime.cast(obj.as_jobject())
}
