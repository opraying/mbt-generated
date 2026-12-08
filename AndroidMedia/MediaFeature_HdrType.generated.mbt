///|
/// Defines the type of HDR (high dynamic range) video.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaFeature.HdrType>
/// java: android.media.MediaFeature$HdrType
pub struct MediaFeature_HdrType(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaFeature_HdrType with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaFeature_HdrType with fn from_jobject(
  obj,
) {
  MediaFeature_HdrType(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaFeature_HdrType with fn static_class_name() {
  Some(b"android/media/MediaFeature$HdrType")
}

///|
pub impl Eq for MediaFeature_HdrType with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaFeature_HdrType with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaFeature_HdrType with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaFeature_HdrType with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaFeature_HdrType with Eq::{equal, not_equal}

///|
pub extend MediaFeature_HdrType with Hash::{hash_combine, hash}

///|
pub extend MediaFeature_HdrType with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaFeature_HdrType with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaFeature_HdrType",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaFeature_HdrType with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaFeature_HdrType {
  fn as_media_feature_hdr_type(Self) -> MediaFeature_HdrType
}

///|
pub impl IsMediaFeature_HdrType for MediaFeature_HdrType with fn as_media_feature_hdr_type(
  self,
) {
  self
}

///|
pub extend MediaFeature_HdrType with IsMediaFeature_HdrType::{
  as_media_feature_hdr_type,
}

///|
pub impl @JavaLang.IsObject for MediaFeature_HdrType with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaFeature_HdrType with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFeature.HdrType#DOLBY_VISION>
pub const MediaFeature_HdrType_DOLBY_VISION : String = "android.media.feature.hdr.dolby_vision"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFeature.HdrType#HDR10>
pub const MediaFeature_HdrType_HDR10 : String = "android.media.feature.hdr.hdr10"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFeature.HdrType#HDR10_PLUS>
pub const MediaFeature_HdrType_HDR10_PLUS : String = "android.media.feature.hdr.hdr10_plus"

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaFeature.HdrType#HLG>
pub const MediaFeature_HdrType_HLG : String = "android.media.feature.hdr.hlg"

///|
pub fn[T : @JniRuntime.JavaObject] MediaFeature_HdrType::cast(
  obj : T,
) -> MediaFeature_HdrType? {
  @JniRuntime.cast(obj.as_jobject())
}
