///|
/// MediaFeature defines various media features, e.g.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFeature>
/// java: android.media.MediaFeature
pub struct MediaFeature(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaFeature with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaFeature with fn from_jobject(obj) {
  MediaFeature(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaFeature with fn static_class_name() {
  Some(b"android/media/MediaFeature")
}

///|
pub impl Eq for MediaFeature with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaFeature with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaFeature with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaFeature with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaFeature with Eq::{equal, not_equal}

///|
pub extend MediaFeature with Hash::{hash_combine, hash}

///|
pub extend MediaFeature with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaFeature with fn to_repr(self) {
  @debug.Repr::opaque_("MediaFeature", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend MediaFeature with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaFeature {
  fn as_media_feature(Self) -> MediaFeature
}

///|
pub impl IsMediaFeature for MediaFeature with fn as_media_feature(self) {
  self
}

///|
pub extend MediaFeature with IsMediaFeature::{as_media_feature}

///|
pub impl @JavaLang.IsObject for MediaFeature with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaFeature with @JavaLang.IsObject::{as_object}

///|
let m_media_feature__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaFeature", b"<init>", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFeature#MediaFeature()>
pub fn MediaFeature::new() -> MediaFeature raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_media_feature__new.invoke_new_0()
  match made {
    Some(obj) => MediaFeature::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaFeature::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaFeature::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaFeature::cast(obj : T) -> MediaFeature? {
  @JniRuntime.cast(obj.as_jobject())
}
