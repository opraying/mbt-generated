///|
/// Defines a seek point in a media stream.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekPoint>
/// java: android.media.MediaParser$SeekPoint
pub struct MediaParser_SeekPoint(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaParser_SeekPoint with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_SeekPoint with fn from_jobject(
  obj,
) {
  MediaParser_SeekPoint(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaParser_SeekPoint with fn static_class_name() {
  Some(b"android/media/MediaParser$SeekPoint")
}

///|
pub impl Eq for MediaParser_SeekPoint with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaParser_SeekPoint with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaParser_SeekPoint with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaParser_SeekPoint with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaParser_SeekPoint with Eq::{equal, not_equal}

///|
pub extend MediaParser_SeekPoint with Hash::{hash_combine, hash}

///|
pub extend MediaParser_SeekPoint with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaParser_SeekPoint with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaParser_SeekPoint",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaParser_SeekPoint with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaParser_SeekPoint {
  fn as_media_parser_seek_point(Self) -> MediaParser_SeekPoint
}

///|
pub impl IsMediaParser_SeekPoint for MediaParser_SeekPoint with fn as_media_parser_seek_point(
  self,
) {
  self
}

///|
pub extend MediaParser_SeekPoint with IsMediaParser_SeekPoint::{
  as_media_parser_seek_point,
}

///|
pub impl @JavaLang.IsObject for MediaParser_SeekPoint with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaParser_SeekPoint with @JavaLang.IsObject::{as_object}

///|
let f_media_parser_seek_point__start : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaParser$SeekPoint", b"START", b"Landroid/media/MediaParser$SeekPoint;",
  true,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekPoint#START>
pub fn MediaParser_SeekPoint::get_start() -> MediaParser_SeekPoint raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  match f_media_parser_seek_point__start.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      MediaParser_SeekPoint::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaParser_SeekPoint::from_jobject(obj)
  }
}

///|
pub fn MediaParser_SeekPoint::start_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_media_parser_seek_point__position : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaParser$SeekPoint", b"position", b"J", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekPoint#position>
pub fn MediaParser_SeekPoint::get_position(
  self : MediaParser_SeekPoint,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  f_media_parser_seek_point__position.get_i64(self.0)
}

///|
pub fn MediaParser_SeekPoint::position_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let f_media_parser_seek_point__time_micros : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/MediaParser$SeekPoint", b"timeMicros", b"J", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekPoint#timeMicros>
pub fn MediaParser_SeekPoint::get_time_micros(
  self : MediaParser_SeekPoint,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  f_media_parser_seek_point__time_micros.get_i64(self.0)
}

///|
pub fn MediaParser_SeekPoint::time_micros_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_seek_point__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$SeekPoint", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekPoint#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaParser_SeekPoint::equals(
  self : MediaParser_SeekPoint,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_media_parser_seek_point__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
pub fn MediaParser_SeekPoint::equals_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_seek_point__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$SeekPoint", b"hashCode", b"()I", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekPoint#hashCode()>
pub fn MediaParser_SeekPoint::hash_code(
  self : MediaParser_SeekPoint,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_parser_seek_point__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaParser_SeekPoint::hash_code_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_parser_seek_point__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaParser$SeekPoint", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaParser.SeekPoint#toString()>
pub fn MediaParser_SeekPoint::to_string_(
  self : MediaParser_SeekPoint,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_parser_seek_point__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaParser_SeekPoint::to_string__available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaParser_SeekPoint::cast(
  obj : T,
) -> MediaParser_SeekPoint? {
  @JniRuntime.cast(obj.as_jobject())
}
