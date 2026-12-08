///|
/// Provides information about a given media codec available on the device.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo>
/// java: android.media.MediaCodecInfo
pub struct MediaCodecInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo with fn from_jobject(obj) {
  MediaCodecInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCodecInfo with fn static_class_name() {
  Some(b"android/media/MediaCodecInfo")
}

///|
pub impl Eq for MediaCodecInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCodecInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCodecInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCodecInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCodecInfo with Eq::{equal, not_equal}

///|
pub extend MediaCodecInfo with Hash::{hash_combine, hash}

///|
pub extend MediaCodecInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCodecInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCodecInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCodecInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCodecInfo {
  fn as_media_codec_info(Self) -> MediaCodecInfo
}

///|
pub impl IsMediaCodecInfo for MediaCodecInfo with fn as_media_codec_info(self) {
  self
}

///|
pub extend MediaCodecInfo with IsMediaCodecInfo::{as_media_codec_info}

///|
pub impl @JavaLang.IsObject for MediaCodecInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCodecInfo with @JavaLang.IsObject::{as_object}

///|
let m_media_codec_info__canonical_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo", b"getCanonicalName", b"()Ljava/lang/String;",
  false,
)

///|
/// Retrieve the underlying codec name.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo#getCanonicalName()>
pub fn MediaCodecInfo::canonical_name(
  self : MediaCodecInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info__canonical_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaCodecInfo::canonical_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info__get_capabilities_for_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo", b"getCapabilitiesForType", b"(Ljava/lang/String;)Landroid/media/MediaCodecInfo$CodecCapabilities;",
  false,
)

///|
/// Enumerates the capabilities of the codec component.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo#getCapabilitiesForType(java.lang.String)>
pub fn MediaCodecInfo::get_capabilities_for_type(
  self : MediaCodecInfo,
  type_ : String,
) -> MediaCodecInfo_CodecCapabilities? {
  let args = m_media_codec_info__get_capabilities_for_type.borrow_args(1)
  args.set_string(0, type_)
  let value = m_media_codec_info__get_capabilities_for_type.invoke_obj(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_codec_info__get_capabilities_for_type.release_args()
  match value {
    None => None
    Some(obj) => Some(MediaCodecInfo_CodecCapabilities::from_jobject(obj))
  }
}

///|
let m_media_codec_info__is_alias : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo", b"isAlias", b"()Z", false,
)

///|
/// Query if the codec is an alias for another underlying codec.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo#isAlias()>
pub fn MediaCodecInfo::is_alias(
  self : MediaCodecInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info__is_alias.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaCodecInfo::is_alias_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info__is_encoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo", b"isEncoder", b"()Z", false,
)

///|
/// Query if the codec is an encoder.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo#isEncoder()>
pub fn MediaCodecInfo::is_encoder(self : MediaCodecInfo) -> Bool {
  let value = m_media_codec_info__is_encoder.invoke_bool_0(self.0)
  value
}

///|
let m_media_codec_info__is_hardware_accelerated : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo", b"isHardwareAccelerated", b"()Z", false,
)

///|
/// Query if the codec is hardware accelerated.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo#isHardwareAccelerated()>
pub fn MediaCodecInfo::is_hardware_accelerated(
  self : MediaCodecInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info__is_hardware_accelerated.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaCodecInfo::is_hardware_accelerated_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info__is_software_only : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo", b"isSoftwareOnly", b"()Z", false,
)

///|
/// Query if the codec is software only.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo#isSoftwareOnly()>
pub fn MediaCodecInfo::is_software_only(
  self : MediaCodecInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info__is_software_only.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaCodecInfo::is_software_only_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info__is_vendor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo", b"isVendor", b"()Z", false,
)

///|
/// Query if the codec is provided by the Android platform (false) or the device manufacturer (true).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo#isVendor()>
pub fn MediaCodecInfo::is_vendor(
  self : MediaCodecInfo,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_codec_info__is_vendor.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaCodecInfo::is_vendor_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_codec_info__name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo", b"getName", b"()Ljava/lang/String;", false,
)

///|
/// Retrieve the codec name.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo#getName()>
pub fn MediaCodecInfo::name(self : MediaCodecInfo) -> String {
  let value = m_media_codec_info__name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_media_codec_info__supported_types : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCodecInfo", b"getSupportedTypes", b"()[Ljava/lang/String;",
  false,
)

///|
/// Query the media types supported by the codec.
/// Docs: <https://developer.android.com/reference/android/media/MediaCodecInfo#getSupportedTypes()>
pub fn MediaCodecInfo::supported_types(
  self : MediaCodecInfo,
) -> @JniRuntime.JObjectArray[@JavaLang.JString]? {
  let value = m_media_codec_info__supported_types.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCodecInfo::cast(
  obj : T,
) -> MediaCodecInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
