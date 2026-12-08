///|
/// The AudioPlaybackConfiguration class collects the information describing an audio playback session.
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackConfiguration>
/// java: android.media.AudioPlaybackConfiguration
pub struct AudioPlaybackConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioPlaybackConfiguration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioPlaybackConfiguration with fn from_jobject(
  obj,
) {
  AudioPlaybackConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioPlaybackConfiguration with fn static_class_name() {
  Some(b"android/media/AudioPlaybackConfiguration")
}

///|
pub impl Eq for AudioPlaybackConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioPlaybackConfiguration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioPlaybackConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioPlaybackConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioPlaybackConfiguration with Eq::{equal, not_equal}

///|
pub extend AudioPlaybackConfiguration with Hash::{hash_combine, hash}

///|
pub extend AudioPlaybackConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioPlaybackConfiguration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioPlaybackConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioPlaybackConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioPlaybackConfiguration {
  fn as_audio_playback_configuration(Self) -> AudioPlaybackConfiguration
}

///|
pub impl IsAudioPlaybackConfiguration for AudioPlaybackConfiguration with fn as_audio_playback_configuration(
  self,
) {
  self
}

///|
pub extend AudioPlaybackConfiguration with IsAudioPlaybackConfiguration::{
  as_audio_playback_configuration,
}

///|
pub impl @AndroidOs.IsParcelable for AudioPlaybackConfiguration with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AudioPlaybackConfiguration with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for AudioPlaybackConfiguration with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioPlaybackConfiguration with @JavaLang.IsObject::{as_object}

///|
let f_audio_playback_configuration__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioPlaybackConfiguration", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/AudioPlaybackConfiguration;>;
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackConfiguration#CREATOR>
pub fn AudioPlaybackConfiguration::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_audio_playback_configuration__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_audio_playback_configuration__audio_attributes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackConfiguration", b"getAudioAttributes", b"()Landroid/media/AudioAttributes;",
  false,
)

///|
/// Return the `AudioAttributes` of the corresponding player.
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackConfiguration#getAudioAttributes()>
pub fn AudioPlaybackConfiguration::audio_attributes(
  self : AudioPlaybackConfiguration,
) -> AudioAttributes? {
  let value = m_audio_playback_configuration__audio_attributes.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AudioAttributes::from_jobject(obj))
  }
}

///|
let m_audio_playback_configuration__audio_device_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackConfiguration", b"getAudioDeviceInfo", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns information about the `AudioDeviceInfo` used for this playback.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackConfiguration#getAudioDeviceInfo()>
pub fn AudioPlaybackConfiguration::audio_device_info(
  self : AudioPlaybackConfiguration,
) -> AudioDeviceInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_audio_playback_configuration__audio_device_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
pub fn AudioPlaybackConfiguration::audio_device_info_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_audio_playback_configuration__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackConfiguration", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackConfiguration#describeContents()>
pub fn AudioPlaybackConfiguration::describe_contents(
  self : AudioPlaybackConfiguration,
) -> Int32 {
  let value = m_audio_playback_configuration__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_audio_playback_configuration__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackConfiguration", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackConfiguration#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AudioPlaybackConfiguration::equals(
  self : AudioPlaybackConfiguration,
  o : T,
) -> Bool {
  let value = m_audio_playback_configuration__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_audio_playback_configuration__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackConfiguration", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackConfiguration#hashCode()>
pub fn AudioPlaybackConfiguration::hash_code(
  self : AudioPlaybackConfiguration,
) -> Int32 {
  let value = m_audio_playback_configuration__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_audio_playback_configuration__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackConfiguration", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackConfiguration#toString()>
pub fn AudioPlaybackConfiguration::to_string_(
  self : AudioPlaybackConfiguration,
) -> String? {
  let value = m_audio_playback_configuration__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_audio_playback_configuration__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioPlaybackConfiguration", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioPlaybackConfiguration#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AudioPlaybackConfiguration::write_to_parcel(
  self : AudioPlaybackConfiguration,
  dest : T,
  flags : Int32,
) -> Unit {
  m_audio_playback_configuration__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioPlaybackConfiguration::cast(
  obj : T,
) -> AudioPlaybackConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}
