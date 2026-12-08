///|
/// Describes a set of encoding profiles for a given media (audio and/or video) profile.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles>
/// java: android.media.EncoderProfiles
pub struct EncoderProfiles(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for EncoderProfiles with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for EncoderProfiles with fn from_jobject(obj) {
  EncoderProfiles(obj)
}

///|
pub impl @JniRuntime.JavaObject for EncoderProfiles with fn static_class_name() {
  Some(b"android/media/EncoderProfiles")
}

///|
pub impl Eq for EncoderProfiles with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for EncoderProfiles with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for EncoderProfiles with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend EncoderProfiles with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend EncoderProfiles with Eq::{equal, not_equal}

///|
pub extend EncoderProfiles with Hash::{hash_combine, hash}

///|
pub extend EncoderProfiles with Show::{output, to_string}

///|
pub impl @debug.Debug for EncoderProfiles with fn to_repr(self) {
  @debug.Repr::opaque_(
    "EncoderProfiles",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend EncoderProfiles with @debug.Debug::{to_repr}

///|
pub(open) trait IsEncoderProfiles {
  fn as_encoder_profiles(Self) -> EncoderProfiles
}

///|
pub impl IsEncoderProfiles for EncoderProfiles with fn as_encoder_profiles(self) {
  self
}

///|
pub extend EncoderProfiles with IsEncoderProfiles::{as_encoder_profiles}

///|
pub impl @JavaLang.IsObject for EncoderProfiles with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend EncoderProfiles with @JavaLang.IsObject::{as_object}

///|
let m_encoder_profiles__audio_profiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles", b"getAudioProfiles", b"()Ljava/util/List;", false,
)

///|
/// Returns the defined audio encoder profiles.
/// signature: ()Ljava/util/List<Landroid/media/EncoderProfiles$AudioProfile;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles#getAudioProfiles()>
pub fn EncoderProfiles::audio_profiles(
  self : EncoderProfiles,
) -> @JavaUtil.List[EncoderProfiles_AudioProfile] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles__audio_profiles.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn EncoderProfiles::audio_profiles_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles__default_duration_seconds : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles", b"getDefaultDurationSeconds", b"()I", false,
)

///|
/// Default recording duration in seconds before the session is terminated.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles#getDefaultDurationSeconds()>
pub fn EncoderProfiles::default_duration_seconds(
  self : EncoderProfiles,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles__default_duration_seconds.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles::default_duration_seconds_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles__recommended_file_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles", b"getRecommendedFileFormat", b"()I", false,
)

///|
/// Recommended output file format
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles#getRecommendedFileFormat()>
pub fn EncoderProfiles::recommended_file_format(
  self : EncoderProfiles,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles__recommended_file_format.invoke_i32_0(self.0)
  value
}

///|
pub fn EncoderProfiles::recommended_file_format_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_encoder_profiles__video_profiles : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/EncoderProfiles", b"getVideoProfiles", b"()Ljava/util/List;", false,
)

///|
/// Returns the defined video encoder profiles.
/// signature: ()Ljava/util/List<Landroid/media/EncoderProfiles$VideoProfile;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/EncoderProfiles#getVideoProfiles()>
pub fn EncoderProfiles::video_profiles(
  self : EncoderProfiles,
) -> @JavaUtil.List[EncoderProfiles_VideoProfile] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_encoder_profiles__video_profiles.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn EncoderProfiles::video_profiles_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] EncoderProfiles::cast(
  obj : T,
) -> EncoderProfiles? {
  @JniRuntime.cast(obj.as_jobject())
}
