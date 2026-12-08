///|
/// Configuration for an audio encoder.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.AudioProfile>
/// java: android.media.EncoderProfiles$AudioProfile
pub struct EncoderProfiles_AudioProfile(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EncoderProfiles_AudioProfile with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EncoderProfiles_AudioProfile with fn from_jobject(
  obj,
) {
  EncoderProfiles_AudioProfile(obj)
}

///|
pub impl @JniRuntime.JavaObject for EncoderProfiles_AudioProfile with fn static_class_name() {
  Some(b"android/media/EncoderProfiles$AudioProfile")
}

///|
pub impl Eq for EncoderProfiles_AudioProfile with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EncoderProfiles_AudioProfile with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EncoderProfiles_AudioProfile with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EncoderProfiles_AudioProfile with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EncoderProfiles_AudioProfile with Eq::{equal, not_equal}

///|
pub extend EncoderProfiles_AudioProfile with Hash::{hash_combine, hash}

///|
pub extend EncoderProfiles_AudioProfile with Show::{output, to_string}

///|
pub impl @debug.Debug for EncoderProfiles_AudioProfile with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EncoderProfiles_AudioProfile",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EncoderProfiles_AudioProfile with @debug.Debug::{to_repr}

///|
pub(open) trait IsEncoderProfiles_AudioProfile {
  fn as_encoder_profiles_audio_profile(Self) -> EncoderProfiles_AudioProfile
}

///|
pub impl IsEncoderProfiles_AudioProfile for EncoderProfiles_AudioProfile with fn as_encoder_profiles_audio_profile(
  self,
) {
  self
}

///|
pub extend EncoderProfiles_AudioProfile with IsEncoderProfiles_AudioProfile::{
  as_encoder_profiles_audio_profile,
}

///|
pub impl @JavaLang.IsObject for EncoderProfiles_AudioProfile with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EncoderProfiles_AudioProfile with @JavaLang.IsObject::{as_object}

///|
let m_encoder_profiles_audio_profile__bitrate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$AudioProfile", b"getBitrate", b"()I", false,
)

///|
/// The target audio output bitrate in bits per second
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.AudioProfile#getBitrate()>
pub fn EncoderProfiles_AudioProfile::bitrate(
  self : EncoderProfiles_AudioProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_audio_profile__bitrate.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_AudioProfile::bitrate_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_audio_profile__channels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$AudioProfile", b"getChannels", b"()I", false,
)

///|
/// The number of audio channels used for the audio track
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.AudioProfile#getChannels()>
pub fn EncoderProfiles_AudioProfile::channels(
  self : EncoderProfiles_AudioProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_audio_profile__channels.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_AudioProfile::channels_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_audio_profile__codec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$AudioProfile", b"getCodec", b"()I", false,
)

///|
/// The audio encoder being used for the audio track.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.AudioProfile#getCodec()>
pub fn EncoderProfiles_AudioProfile::codec(
  self : EncoderProfiles_AudioProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_audio_profile__codec.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_AudioProfile::codec_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_audio_profile__media_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$AudioProfile", b"getMediaType", b"()Ljava/lang/String;",
  false,
)

///|
/// The media type of the audio encoder being used for the video track
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.AudioProfile#getMediaType()>
pub fn EncoderProfiles_AudioProfile::media_type(
  self : EncoderProfiles_AudioProfile,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_audio_profile__media_type.invoke_string_0(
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
pub fn EncoderProfiles_AudioProfile::media_type_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_audio_profile__profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$AudioProfile", b"getProfile", b"()I", false,
)

///|
/// The audio encoder profile being used for the audio track
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.AudioProfile#getProfile()>
pub fn EncoderProfiles_AudioProfile::profile(
  self : EncoderProfiles_AudioProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_audio_profile__profile.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_AudioProfile::profile_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles_audio_profile__sample_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles$AudioProfile", b"getSampleRate", b"()I", false,
)

///|
/// The audio sampling rate used for the audio track
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles.AudioProfile#getSampleRate()>
pub fn EncoderProfiles_AudioProfile::sample_rate(
  self : EncoderProfiles_AudioProfile,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles_audio_profile__sample_rate.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles_AudioProfile::sample_rate_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] EncoderProfiles_AudioProfile::cast(
  obj : T,
) -> EncoderProfiles_AudioProfile? {
  @JniRuntime.cast(obj.as_jobject())
}
