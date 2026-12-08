///|
/// Contains description of a parameter.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.ParameterDescriptor>
/// java: android.media.MediaCodec$ParameterDescriptor
pub struct MediaCodec_ParameterDescriptor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodec_ParameterDescriptor with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_ParameterDescriptor with fn from_jobject(
  obj,
) {
  MediaCodec_ParameterDescriptor(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodec_ParameterDescriptor with fn static_class_name() {
  Some(b"android/media/MediaCodec$ParameterDescriptor")
}

///|
pub impl Eq for MediaCodec_ParameterDescriptor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodec_ParameterDescriptor with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodec_ParameterDescriptor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodec_ParameterDescriptor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodec_ParameterDescriptor with Eq::{equal, not_equal}

///|
pub extend MediaCodec_ParameterDescriptor with Hash::{hash_combine, hash}

///|
pub extend MediaCodec_ParameterDescriptor with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodec_ParameterDescriptor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodec_ParameterDescriptor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodec_ParameterDescriptor with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodec_ParameterDescriptor {
  fn as_media_codec_parameter_descriptor(Self) -> MediaCodec_ParameterDescriptor
}

///|
pub impl IsMediaCodec_ParameterDescriptor for MediaCodec_ParameterDescriptor with fn as_media_codec_parameter_descriptor(
  self,
) {
  self
}

///|
pub extend MediaCodec_ParameterDescriptor with IsMediaCodec_ParameterDescriptor::{
  as_media_codec_parameter_descriptor,
}

///|
pub impl @JavaLang.IsObject for MediaCodec_ParameterDescriptor with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodec_ParameterDescriptor with @JavaLang.IsObject::{as_object}

///|
let m_media_codec_parameter_descriptor__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$ParameterDescriptor", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.ParameterDescriptor#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaCodec_ParameterDescriptor::equals(
  self : MediaCodec_ParameterDescriptor,
  o : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_codec_parameter_descriptor__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
pub fn MediaCodec_ParameterDescriptor::equals_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_codec_parameter_descriptor__get_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$ParameterDescriptor", b"getType", b"()I", false,
)

///|
/// Returns the type of the parameter.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.ParameterDescriptor#getType()>
pub fn MediaCodec_ParameterDescriptor::get_type(
  self : MediaCodec_ParameterDescriptor,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_codec_parameter_descriptor__get_type.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaCodec_ParameterDescriptor::get_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_codec_parameter_descriptor__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$ParameterDescriptor", b"hashCode", b"()I", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.ParameterDescriptor#hashCode()>
pub fn MediaCodec_ParameterDescriptor::hash_code(
  self : MediaCodec_ParameterDescriptor,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_codec_parameter_descriptor__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaCodec_ParameterDescriptor::hash_code_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_codec_parameter_descriptor__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodec$ParameterDescriptor", b"getName", b"()Ljava/lang/String;",
  false,
)

///|
/// Returns the name of the parameter.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodec.ParameterDescriptor#getName()>
pub fn MediaCodec_ParameterDescriptor::name(
  self : MediaCodec_ParameterDescriptor,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_codec_parameter_descriptor__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaCodec_ParameterDescriptor::name_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodec_ParameterDescriptor::cast(
  obj : T,
) -> MediaCodec_ParameterDescriptor? {
  @JniRuntime.cast(obj.as_jobject())
}
