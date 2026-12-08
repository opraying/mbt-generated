///|
/// Holds information associated with a track.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.TrackData>
/// java: android.media.MediaParser$TrackData
pub struct MediaParser_TrackData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaParser_TrackData with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_TrackData with fn from_jobject(
  obj,
) {
  MediaParser_TrackData(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_TrackData with fn static_class_name() {
  Some(b"android/media/MediaParser$TrackData")
}

///|
pub impl Eq for MediaParser_TrackData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaParser_TrackData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaParser_TrackData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaParser_TrackData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaParser_TrackData with Eq::{equal, not_equal}

///|
pub extend MediaParser_TrackData with Hash::{hash_combine, hash}

///|
pub extend MediaParser_TrackData with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaParser_TrackData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaParser_TrackData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaParser_TrackData with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaParser_TrackData {
  fn as_media_parser_track_data(Self) -> MediaParser_TrackData
}

///|
pub impl IsMediaParser_TrackData for MediaParser_TrackData with fn as_media_parser_track_data(
  self,
) {
  self
}

///|
pub extend MediaParser_TrackData with IsMediaParser_TrackData::{
  as_media_parser_track_data,
}

///|
pub impl @JavaLang.IsObject for MediaParser_TrackData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaParser_TrackData with @JavaLang.IsObject::{as_object}

///|
let f_media_parser_track_data__drm_init_data : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaParser$TrackData", b"drmInitData", b"Landroid/media/DrmInitData;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.TrackData#drmInitData>
pub fn MediaParser_TrackData::get_drm_init_data(
  self : MediaParser_TrackData,
) -> DrmInitData? raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_media_parser_track_data__drm_init_data.get_obj(self.0) {
    None => None
    Some(obj) => Some(DrmInitData::from_jobject(obj))
  }
}

///|
pub fn MediaParser_TrackData::drm_init_data_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_media_parser_track_data__media_format : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaParser$TrackData", b"mediaFormat", b"Landroid/media/MediaFormat;",
  false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.TrackData#mediaFormat>
pub fn MediaParser_TrackData::get_media_format(
  self : MediaParser_TrackData,
) -> MediaFormat raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_media_parser_track_data__media_format.get_obj(self.0) {
    None => {
      @JniRuntime.abort_null()
      MediaFormat::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaFormat::from_jobject(obj)
  }
}

///|
pub fn MediaParser_TrackData::media_format_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaParser_TrackData::cast(
  obj : T,
) -> MediaParser_TrackData? {
  @JniRuntime.cast(obj.as_jobject())
}
