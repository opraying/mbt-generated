///|
/// Maps seek positions to `SeekPoint SeekPoints` in the stream.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekMap>
/// java: android.media.MediaParser$SeekMap
pub struct MediaParser_SeekMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaParser_SeekMap with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_SeekMap with fn from_jobject(
  obj,
) {
  MediaParser_SeekMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_SeekMap with fn static_class_name() {
  Some(b"android/media/MediaParser$SeekMap")
}

///|
pub impl Eq for MediaParser_SeekMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaParser_SeekMap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaParser_SeekMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaParser_SeekMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaParser_SeekMap with Eq::{equal, not_equal}

///|
pub extend MediaParser_SeekMap with Hash::{hash_combine, hash}

///|
pub extend MediaParser_SeekMap with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaParser_SeekMap with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaParser_SeekMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaParser_SeekMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaParser_SeekMap {
  fn as_media_parser_seek_map(Self) -> MediaParser_SeekMap
}

///|
pub impl IsMediaParser_SeekMap for MediaParser_SeekMap with fn as_media_parser_seek_map(
  self,
) {
  self
}

///|
pub extend MediaParser_SeekMap with IsMediaParser_SeekMap::{
  as_media_parser_seek_map,
}

///|
pub impl @JavaLang.IsObject for MediaParser_SeekMap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaParser_SeekMap with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekMap#UNKNOWN_DURATION>
pub const MediaParser_SeekMap_UNKNOWN_DURATION : Int32 = -2147483648

///|
let m_media_parser_seek_map__duration_micros : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$SeekMap", b"getDurationMicros", b"()J", false,
)

///|
/// Returns the duration of the stream in microseconds or `#UNKNOWN_DURATION` if the duration is unknown.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekMap#getDurationMicros()>
pub fn MediaParser_SeekMap::duration_micros(
  self : MediaParser_SeekMap,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_parser_seek_map__duration_micros.invoke_i64_0(self.0)
  value
}

///|
pub fn MediaParser_SeekMap::duration_micros_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_seek_map__get_seek_points : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$SeekMap", b"getSeekPoints", b"(J)Landroid/util/Pair;",
  false,
)

///|
/// Obtains `SeekPoint SeekPoints` for the specified seek time in microseconds.
/// signature: (J)Landroid/util/Pair<Landroid/media/MediaParser$SeekPoint;Landroid/media/MediaParser$SeekPoint;>;
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekMap#getSeekPoints(long)>
pub fn MediaParser_SeekMap::get_seek_points(
  self : MediaParser_SeekMap,
  time_micros : Int64,
) -> @AndroidUtil.Pair[MediaParser_SeekPoint, MediaParser_SeekPoint] raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_parser_seek_map__get_seek_points.invoke_obj_i64(
    self.0,
    time_micros,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidUtil.Pair::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidUtil.Pair::from_jobject(obj)
  }
}

///|
pub fn MediaParser_SeekMap::get_seek_points_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_seek_map__is_seekable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$SeekMap", b"isSeekable", b"()Z", false,
)

///|
/// Returns whether seeking is supported.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekMap#isSeekable()>
pub fn MediaParser_SeekMap::is_seekable(
  self : MediaParser_SeekMap,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_parser_seek_map__is_seekable.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaParser_SeekMap::is_seekable_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaParser_SeekMap::cast(
  obj : T,
) -> MediaParser_SeekMap? {
  @JniRuntime.cast(obj.as_jobject())
}
