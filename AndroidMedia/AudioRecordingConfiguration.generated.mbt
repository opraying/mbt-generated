///|
/// The AudioRecordingConfiguration class collects the information describing an audio recording session.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration>
/// java: android.media.AudioRecordingConfiguration
pub struct AudioRecordingConfiguration(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioRecordingConfiguration with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioRecordingConfiguration with fn from_jobject(
  obj,
) {
  AudioRecordingConfiguration(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioRecordingConfiguration with fn static_class_name() {
  Some(b"android/media/AudioRecordingConfiguration")
}

///|
pub impl Eq for AudioRecordingConfiguration with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioRecordingConfiguration with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioRecordingConfiguration with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioRecordingConfiguration with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioRecordingConfiguration with Eq::{equal, not_equal}

///|
pub extend AudioRecordingConfiguration with Hash::{hash_combine, hash}

///|
pub extend AudioRecordingConfiguration with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioRecordingConfiguration with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioRecordingConfiguration",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioRecordingConfiguration with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioRecordingConfiguration {
  fn as_audio_recording_configuration(Self) -> AudioRecordingConfiguration
}

///|
pub impl IsAudioRecordingConfiguration for AudioRecordingConfiguration with fn as_audio_recording_configuration(
  self,
) {
  self
}

///|
pub extend AudioRecordingConfiguration with IsAudioRecordingConfiguration::{
  as_audio_recording_configuration,
}

///|
pub impl @AndroidOs.IsParcelable for AudioRecordingConfiguration with fn as_parcelable(
  self,
) {
  @AndroidOs.Parcelable::from_jobject(self.0)
}

///|
pub extend AudioRecordingConfiguration with @AndroidOs.IsParcelable::{
  as_parcelable,
}

///|
pub impl @JavaLang.IsObject for AudioRecordingConfiguration with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioRecordingConfiguration with @JavaLang.IsObject::{as_object}

///|
let f_audio_recording_configuration__creator : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"android/media/AudioRecordingConfiguration", b"CREATOR", b"Landroid/os/Parcelable$Creator;",
  true,
)

///|
/// signature: Landroid/os/Parcelable$Creator<Landroid/media/AudioRecordingConfiguration;>;
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#CREATOR>
pub fn AudioRecordingConfiguration::get_creator() -> @AndroidOs.Parcelable_Creator[
  @JniRuntime.JObject,
] {
  match f_audio_recording_configuration__creator.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Parcelable_Creator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Parcelable_Creator::from_jobject(obj)
  }
}

///|
let m_audio_recording_configuration__audio_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"getAudioDevice", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns information about the audio input device used for this recording.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#getAudioDevice()>
pub fn AudioRecordingConfiguration::audio_device(
  self : AudioRecordingConfiguration,
) -> AudioDeviceInfo? {
  let value = m_audio_recording_configuration__audio_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
let m_audio_recording_configuration__audio_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"getAudioSource", b"()I", false,
)

///|
/// Returns the audio source currently used to configure the capture path.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#getAudioSource()>
pub fn AudioRecordingConfiguration::audio_source(
  self : AudioRecordingConfiguration,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_recording_configuration__audio_source.invoke_i32_0(self.0)
  value
}

///|
pub fn AudioRecordingConfiguration::audio_source_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_recording_configuration__client_audio_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"getClientAudioSessionId", b"()I",
  false,
)

///|
/// Returns the session number of the recording, see `AudioRecord#getAudioSessionId()`.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#getClientAudioSessionId()>
pub fn AudioRecordingConfiguration::client_audio_session_id(
  self : AudioRecordingConfiguration,
) -> Int32 {
  let value = m_audio_recording_configuration__client_audio_session_id.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_audio_recording_configuration__client_audio_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"getClientAudioSource", b"()I",
  false,
)

///|
/// Returns the audio source selected by the client.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#getClientAudioSource()>
pub fn AudioRecordingConfiguration::client_audio_source(
  self : AudioRecordingConfiguration,
) -> Int32 {
  let value = m_audio_recording_configuration__client_audio_source.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_audio_recording_configuration__client_effects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"getClientEffects", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the list of `AudioEffect.Descriptor` for all effects currently enabled on the audio capture client (e.g.
/// signature: ()Ljava/util/List<Landroid/media/audiofx/AudioEffect$Descriptor;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#getClientEffects()>
pub fn AudioRecordingConfiguration::client_effects(
  self : AudioRecordingConfiguration,
) -> @JavaUtil.List[@AndroidMediaAudiofx.AudioEffect_Descriptor] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_recording_configuration__client_effects.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AudioRecordingConfiguration::client_effects_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_recording_configuration__client_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"getClientFormat", b"()Landroid/media/AudioFormat;",
  false,
)

///|
/// Returns the audio format at which the client application is recording audio.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#getClientFormat()>
pub fn AudioRecordingConfiguration::client_format(
  self : AudioRecordingConfiguration,
) -> AudioFormat? {
  let value = m_audio_recording_configuration__client_format.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AudioFormat::from_jobject(obj))
  }
}

///|
let m_audio_recording_configuration__describe_contents : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"describeContents", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#describeContents()>
pub fn AudioRecordingConfiguration::describe_contents(
  self : AudioRecordingConfiguration,
) -> Int32 {
  let value = m_audio_recording_configuration__describe_contents.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_audio_recording_configuration__effects : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"getEffects", b"()Ljava/util/List;",
  false,
)

///|
/// Returns the list of `AudioEffect.Descriptor` for all effects currently enabled on the capture stream.
/// signature: ()Ljava/util/List<Landroid/media/audiofx/AudioEffect$Descriptor;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#getEffects()>
pub fn AudioRecordingConfiguration::effects(
  self : AudioRecordingConfiguration,
) -> @JavaUtil.List[@AndroidMediaAudiofx.AudioEffect_Descriptor] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_recording_configuration__effects.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn AudioRecordingConfiguration::effects_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_recording_configuration__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] AudioRecordingConfiguration::equals(
  self : AudioRecordingConfiguration,
  o : T,
) -> Bool {
  let value = m_audio_recording_configuration__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_audio_recording_configuration__format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"getFormat", b"()Landroid/media/AudioFormat;",
  false,
)

///|
/// Returns the audio format at which audio is recorded on this Android device.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#getFormat()>
pub fn AudioRecordingConfiguration::format(
  self : AudioRecordingConfiguration,
) -> AudioFormat? {
  let value = m_audio_recording_configuration__format.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioFormat::from_jobject(obj))
  }
}

///|
let m_audio_recording_configuration__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#hashCode()>
pub fn AudioRecordingConfiguration::hash_code(
  self : AudioRecordingConfiguration,
) -> Int32 {
  let value = m_audio_recording_configuration__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_audio_recording_configuration__is_client_silenced : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"isClientSilenced", b"()Z", false,
)

///|
/// Returns true if the audio returned to the client is currently being silenced by the audio framework due to concurrent capture policy (e.g the capturing application does not have an
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#isClientSilenced()>
pub fn AudioRecordingConfiguration::is_client_silenced(
  self : AudioRecordingConfiguration,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_audio_recording_configuration__is_client_silenced.invoke_bool_0(
    self.0,
  )
  value
}

///|
pub fn AudioRecordingConfiguration::is_client_silenced_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_audio_recording_configuration__write_to_parcel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecordingConfiguration", b"writeToParcel", b"(Landroid/os/Parcel;I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecordingConfiguration#writeToParcel(android.os.Parcel,%20int)>
pub fn[T : @AndroidOs.IsParcel] AudioRecordingConfiguration::write_to_parcel(
  self : AudioRecordingConfiguration,
  dest : T,
  flags : Int32,
) -> Unit {
  m_audio_recording_configuration__write_to_parcel.invoke_void_obj_i32(
    self.0,
    dest.as_parcel().as_jobject(),
    flags,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioRecordingConfiguration::cast(
  obj : T,
) -> AudioRecordingConfiguration? {
  @JniRuntime.cast(obj.as_jobject())
}
