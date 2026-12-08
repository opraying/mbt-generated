///|
/// Configuration for a video encoder.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile>
/// java: android.media.EncoderProfiles$VideoProfile
pub struct EncoderProfiles_VideoProfile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EncoderProfiles_VideoProfile with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EncoderProfiles_VideoProfile with fn from_jobject(
  obj,
) {
  EncoderProfiles_VideoProfile(obj)
}

///|
pub impl @JniRuntime.JavaObject for EncoderProfiles_VideoProfile with fn static_class_name() {
  Some(b"android/media/EncoderProfiles$VideoProfile")
}

///|
pub impl Eq for EncoderProfiles_VideoProfile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EncoderProfiles_VideoProfile with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EncoderProfiles_VideoProfile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EncoderProfiles_VideoProfile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EncoderProfiles_VideoProfile with Eq::{equal, not_equal}

///|
pub extend EncoderProfiles_VideoProfile with Hash::{hash_combine, hash}

///|
pub extend EncoderProfiles_VideoProfile with Show::{output, to_string}

///|
pub impl @debug.Debug for EncoderProfiles_VideoProfile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EncoderProfiles_VideoProfile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EncoderProfiles_VideoProfile with @debug.Debug::{to_repr}

///|
pub(open) trait IsEncoderProfiles_VideoProfile {
  fn as_encoder_profiles_video_profile(Self) -> EncoderProfiles_VideoProfile
}

///|
pub impl IsEncoderProfiles_VideoProfile for EncoderProfiles_VideoProfile with fn as_encoder_profiles_video_profile(
  self,
) {
  self
}

///|
pub extend EncoderProfiles_VideoProfile with IsEncoderProfiles_VideoProfile::{
  as_encoder_profiles_video_profile,
}

///|
pub impl @JavaLang.IsObject for EncoderProfiles_VideoProfile with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EncoderProfiles_VideoProfile with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#HDR_DOLBY_VISION>
pub const EncoderProfiles_VideoProfile_HDR_DOLBY_VISION : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#HDR_HDR10>
pub const EncoderProfiles_VideoProfile_HDR_HDR10 : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#HDR_HDR10PLUS>
pub const EncoderProfiles_VideoProfile_HDR_HDR10PLUS : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#HDR_HLG>
pub const EncoderProfiles_VideoProfile_HDR_HLG : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#HDR_NONE>
pub const EncoderProfiles_VideoProfile_HDR_NONE : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#YUV_420>
pub const EncoderProfiles_VideoProfile_YUV_420 : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#YUV_422>
pub const EncoderProfiles_VideoProfile_YUV_422 : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#YUV_444>
pub const EncoderProfiles_VideoProfile_YUV_444 : Int32 = 2

///|
let m_encoder_profiles_video_profile__bit_depth : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$VideoProfile", b"getBitDepth", b"()I", false,
)

///|
/// The bit depth of the encoded video.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#getBitDepth()>
pub fn EncoderProfiles_VideoProfile::bit_depth(
  self : EncoderProfiles_VideoProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_encoder_profiles_video_profile__bit_depth.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_VideoProfile::bit_depth_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_encoder_profiles_video_profile__bitrate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$VideoProfile", b"getBitrate", b"()I", false,
)

///|
/// The target video output bitrate in bits per second
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#getBitrate()>
pub fn EncoderProfiles_VideoProfile::bitrate(
  self : EncoderProfiles_VideoProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_video_profile__bitrate.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_VideoProfile::bitrate_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_video_profile__chroma_subsampling : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$VideoProfile", b"getChromaSubsampling", b"()I",
  false,
)

///|
/// The chroma subsampling of the encoded video.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#getChromaSubsampling()>
pub fn EncoderProfiles_VideoProfile::chroma_subsampling(
  self : EncoderProfiles_VideoProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_encoder_profiles_video_profile__chroma_subsampling.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn EncoderProfiles_VideoProfile::chroma_subsampling_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_encoder_profiles_video_profile__codec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$VideoProfile", b"getCodec", b"()I", false,
)

///|
/// The video encoder being used for the video track
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#getCodec()>
pub fn EncoderProfiles_VideoProfile::codec(
  self : EncoderProfiles_VideoProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_video_profile__codec.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_VideoProfile::codec_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_video_profile__frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$VideoProfile", b"getFrameRate", b"()I", false,
)

///|
/// The target video frame rate in frames per second.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#getFrameRate()>
pub fn EncoderProfiles_VideoProfile::frame_rate(
  self : EncoderProfiles_VideoProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_video_profile__frame_rate.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_VideoProfile::frame_rate_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_video_profile__hdr_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$VideoProfile", b"getHdrFormat", b"()I", false,
)

///|
/// The HDR format of the encoded video.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#getHdrFormat()>
pub fn EncoderProfiles_VideoProfile::hdr_format(
  self : EncoderProfiles_VideoProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_encoder_profiles_video_profile__hdr_format.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_VideoProfile::hdr_format_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_encoder_profiles_video_profile__height : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$VideoProfile", b"getHeight", b"()I", false,
)

///|
/// The target video frame height in pixels
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#getHeight()>
pub fn EncoderProfiles_VideoProfile::height(
  self : EncoderProfiles_VideoProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_video_profile__height.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_VideoProfile::height_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_video_profile__media_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$VideoProfile", b"getMediaType", b"()Ljava/lang/String;",
  false,
)

///|
/// The media type of the video encoder being used for the video track
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#getMediaType()>
pub fn EncoderProfiles_VideoProfile::media_type(
  self : EncoderProfiles_VideoProfile,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_video_profile__media_type.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn EncoderProfiles_VideoProfile::media_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_video_profile__profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$VideoProfile", b"getProfile", b"()I", false,
)

///|
/// The video encoder profile being used for the video track.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#getProfile()>
pub fn EncoderProfiles_VideoProfile::profile(
  self : EncoderProfiles_VideoProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_video_profile__profile.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_VideoProfile::profile_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_video_profile__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$VideoProfile", b"getWidth", b"()I", false,
)

///|
/// The target video frame width in pixels
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.VideoProfile#getWidth()>
pub fn EncoderProfiles_VideoProfile::width(
  self : EncoderProfiles_VideoProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_video_profile__width.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_VideoProfile::width_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] EncoderProfiles_VideoProfile::cast(
  obj : T,
) -> EncoderProfiles_VideoProfile? {
  @JniRuntime.cast(obj.as_jobject())
}
