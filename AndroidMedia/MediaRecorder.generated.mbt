///|
/// Used to record audio and video.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder>
/// java: android.media.MediaRecorder
pub struct MediaRecorder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaRecorder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder with fn from_jobject(obj) {
  MediaRecorder(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaRecorder with fn static_class_name() {
  Some(b"android/media/MediaRecorder")
}

///|
pub impl Eq for MediaRecorder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaRecorder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaRecorder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaRecorder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaRecorder with Eq::{equal, not_equal}

///|
pub extend MediaRecorder with Hash::{hash_combine, hash}

///|
pub extend MediaRecorder with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaRecorder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaRecorder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaRecorder with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaRecorder {
  fn as_media_recorder(Self) -> MediaRecorder
}

///|
pub impl IsMediaRecorder for MediaRecorder with fn as_media_recorder(self) {
  self
}

///|
pub extend MediaRecorder with IsMediaRecorder::{as_media_recorder}

///|
pub impl IsAudioRecordingMonitor for MediaRecorder with fn as_audio_recording_monitor(
  self,
) {
  AudioRecordingMonitor::from_jobject(self.0)
}

///|
pub extend MediaRecorder with IsAudioRecordingMonitor::{
  as_audio_recording_monitor,
}

///|
pub impl IsAudioRouting for MediaRecorder with fn as_audio_routing(self) {
  AudioRouting::from_jobject(self.0)
}

///|
pub extend MediaRecorder with IsAudioRouting::{as_audio_routing}

///|
pub impl IsMicrophoneDirection for MediaRecorder with fn as_microphone_direction(
  self,
) {
  MicrophoneDirection::from_jobject(self.0)
}

///|
pub extend MediaRecorder with IsMicrophoneDirection::{as_microphone_direction}

///|
pub impl @JavaLang.IsObject for MediaRecorder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaRecorder with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#MEDIA_ERROR_SERVER_DIED>
pub const MediaRecorder_MEDIA_ERROR_SERVER_DIED : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#MEDIA_RECORDER_ERROR_UNKNOWN>
pub const MediaRecorder_MEDIA_RECORDER_ERROR_UNKNOWN : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#MEDIA_RECORDER_INFO_MAX_DURATION_REACHED>
pub const MediaRecorder_MEDIA_RECORDER_INFO_MAX_DURATION_REACHED : Int32 = 800

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#MEDIA_RECORDER_INFO_MAX_FILESIZE_APPROACHING>
pub const MediaRecorder_MEDIA_RECORDER_INFO_MAX_FILESIZE_APPROACHING : Int32 = 802

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#MEDIA_RECORDER_INFO_MAX_FILESIZE_REACHED>
pub const MediaRecorder_MEDIA_RECORDER_INFO_MAX_FILESIZE_REACHED : Int32 = 801

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#MEDIA_RECORDER_INFO_NEXT_OUTPUT_FILE_STARTED>
pub const MediaRecorder_MEDIA_RECORDER_INFO_NEXT_OUTPUT_FILE_STARTED : Int32 = 803

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#MEDIA_RECORDER_INFO_UNKNOWN>
pub const MediaRecorder_MEDIA_RECORDER_INFO_UNKNOWN : Int32 = 1

///|
let m_media_recorder__active_microphones : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"getActiveMicrophones", b"()Ljava/util/List;",
  false,
)

///|
/// Return A lists of `MicrophoneInfo` representing the active microphones.
/// signature: ()Ljava/util/List<Landroid/media/MicrophoneInfo;>;
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#getActiveMicrophones()>
pub fn MediaRecorder::active_microphones(
  self : MediaRecorder,
) -> @JavaUtil.List[MicrophoneInfo]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_recorder__active_microphones.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
pub fn MediaRecorder::active_microphones_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_recorder__active_recording_configuration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"getActiveRecordingConfiguration", b"()Landroid/media/AudioRecordingConfiguration;",
  false,
)

///|
/// Returns the current active audio recording for this audio recorder.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#getActiveRecordingConfiguration()>
pub fn MediaRecorder::active_recording_configuration(
  self : MediaRecorder,
) -> AudioRecordingConfiguration? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_recorder__active_recording_configuration.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(AudioRecordingConfiguration::from_jobject(obj))
  }
}

///|
pub fn MediaRecorder::active_recording_configuration_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_recorder__add_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"addOnRoutingChangedListener", b"(Landroid/media/AudioRouting$OnRoutingChangedListener;Landroid/os/Handler;)V",
  false,
)

///|
/// Adds an `AudioRouting.OnRoutingChangedListener` to receive notifications of routing changes on this MediaRecorder.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#addOnRoutingChangedListener(android.media.AudioRouting.OnRoutingChangedListener,%20android.os.Handler)>
pub fn[T0 : IsAudioRouting_OnRoutingChangedListener, T1 : @AndroidOs.IsHandler] MediaRecorder::add_on_routing_changed_listener(
  self : MediaRecorder,
  listener : T0,
  handler : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_recorder__add_on_routing_changed_listener.invoke_void_obj_obj(
    self.0,
    listener.as_audio_routing_on_routing_changed_listener().as_jobject(),
    handler.as_handler().as_jobject(),
  )
}

///|
pub fn MediaRecorder::add_on_routing_changed_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_recorder__audio_source_max : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"getAudioSourceMax", b"()I", true,
)

///|
/// Gets the maximum value for audio sources.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#getAudioSourceMax()>
pub fn MediaRecorder::audio_source_max() -> Int32 {
  let value = m_media_recorder__audio_source_max.invoke_static_i32_0()
  value
}

///|
let m_media_recorder__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#finalize()>
pub fn MediaRecorder::finalize(self : MediaRecorder) -> Unit {
  m_media_recorder__finalize.invoke_void_0(self.0)
}

///|
let m_media_recorder__is_privacy_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"isPrivacySensitive", b"()Z", false,
)

///|
/// Returns whether this MediaRecorder is marked as privacy sensitive or not with regard to audio capture.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#isPrivacySensitive()>
pub fn MediaRecorder::is_privacy_sensitive(
  self : MediaRecorder,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_recorder__is_privacy_sensitive.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaRecorder::is_privacy_sensitive_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_recorder__log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"getLogSessionId", b"()Landroid/media/metrics/LogSessionId;",
  false,
)

///|
/// Returns the `LogSessionId` for MediaRecorder.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#getLogSessionId()>
pub fn MediaRecorder::log_session_id(
  self : MediaRecorder,
) -> @AndroidMediaMetrics.LogSessionId raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_media_recorder__log_session_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidMediaMetrics.LogSessionId::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidMediaMetrics.LogSessionId::from_jobject(obj)
  }
}

///|
pub fn MediaRecorder::log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_recorder__max_amplitude : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"getMaxAmplitude", b"()I", false,
)

///|
/// Returns the maximum absolute amplitude that was sampled since the last call to this method.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#getMaxAmplitude()>
pub fn MediaRecorder::max_amplitude(self : MediaRecorder) -> Int32 {
  let value = m_media_recorder__max_amplitude.invoke_i32_0(self.0)
  value
}

///|
let m_media_recorder__metrics : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"getMetrics", b"()Landroid/os/PersistableBundle;",
  false,
)

///|
/// Return Metrics data about the current Mediarecorder instance.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#getMetrics()>
pub fn MediaRecorder::metrics(
  self : MediaRecorder,
) -> @AndroidOs.PersistableBundle? {
  let value = m_media_recorder__metrics.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.PersistableBundle::from_jobject(obj))
  }
}

///|
let m_media_recorder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"<init>", b"()V", false,
)

///|
/// Default constructor.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#MediaRecorder()>
pub fn MediaRecorder::new() -> MediaRecorder {
  let made = m_media_recorder__new.invoke_new_0()
  match made {
    Some(obj) => MediaRecorder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRecorder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_recorder__new_context : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Default constructor.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#MediaRecorder(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] MediaRecorder::new_context(
  context : T,
) -> MediaRecorder raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let made = m_media_recorder__new_context.invoke_new_obj(
    context.as_context().as_jobject(),
  )
  match made {
    Some(obj) => MediaRecorder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaRecorder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MediaRecorder::new_context_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_recorder__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"pause", b"()V", false,
)

///|
/// Pauses recording. Call this after start().
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#pause()>
pub fn MediaRecorder::pause(self : MediaRecorder) -> Unit {
  m_media_recorder__pause.invoke_void_0(self.0)
}

///|
let m_media_recorder__preferred_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"getPreferredDevice", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns the selected input device specified by `#setPreferredDevice`.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#getPreferredDevice()>
pub fn MediaRecorder::preferred_device(
  self : MediaRecorder,
) -> AudioDeviceInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_recorder__preferred_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
pub fn MediaRecorder::preferred_device_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_recorder__prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"prepare", b"()V", false,
)

///|
/// Prepares the recorder to begin capturing and encoding data.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#prepare()>
pub fn MediaRecorder::prepare(
  self : MediaRecorder,
) -> Unit raise @JniRuntime.JniError {
  m_media_recorder__prepare.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_media_recorder__register_audio_recording_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"registerAudioRecordingCallback", b"(Ljava/util/concurrent/Executor;Landroid/media/AudioManager$AudioRecordingCallback;)V",
  false,
)

///|
/// Register a callback to be notified of audio capture changes via a `AudioManager.AudioRecordingCallback`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#registerAudioRecordingCallback(java.util.concurrent.Executor,%20android.media.AudioManager.AudioRecordingCallback)>
pub fn[
  T0 : @JavaUtilConcurrent.IsExecutor,
  T1 : IsAudioManager_AudioRecordingCallback,
] MediaRecorder::register_audio_recording_callback(
  self : MediaRecorder,
  executor : T0,
  cb : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_recorder__register_audio_recording_callback.invoke_void_obj_obj(
    self.0,
    executor.as_executor().as_jobject(),
    cb.as_audio_manager_audio_recording_callback().as_jobject(),
  )
}

///|
pub fn MediaRecorder::register_audio_recording_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_recorder__release : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"release", b"()V", false,
)

///|
/// Releases resources associated with this MediaRecorder object.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#release()>
pub fn MediaRecorder::release(self : MediaRecorder) -> Unit {
  m_media_recorder__release.invoke_void_0(self.0)
}

///|
let m_media_recorder__remove_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"removeOnRoutingChangedListener", b"(Landroid/media/AudioRouting$OnRoutingChangedListener;)V",
  false,
)

///|
/// Removes an `AudioRouting.OnRoutingChangedListener` which has been previously added to receive rerouting notifications.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#removeOnRoutingChangedListener(android.media.AudioRouting.OnRoutingChangedListener)>
pub fn[T : IsAudioRouting_OnRoutingChangedListener] MediaRecorder::remove_on_routing_changed_listener(
  self : MediaRecorder,
  listener : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_recorder__remove_on_routing_changed_listener.invoke_void_obj(
    self.0,
    listener.as_audio_routing_on_routing_changed_listener().as_jobject(),
  )
}

///|
pub fn MediaRecorder::remove_on_routing_changed_listener_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_recorder__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"reset", b"()V", false,
)

///|
/// Restarts the MediaRecorder to its idle state.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#reset()>
pub fn MediaRecorder::reset(self : MediaRecorder) -> Unit {
  m_media_recorder__reset.invoke_void_0(self.0)
}

///|
let m_media_recorder__resume_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"resume", b"()V", false,
)

///|
/// Resumes recording. Call this after start().
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#resume()>
pub fn MediaRecorder::resume_(self : MediaRecorder) -> Unit {
  m_media_recorder__resume_.invoke_void_0(self.0)
}

///|
let m_media_recorder__routed_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"getRoutedDevice", b"()Landroid/media/AudioDeviceInfo;",
  false,
)

///|
/// Returns an `AudioDeviceInfo` identifying the current routing of this MediaRecorder Note: The query is only valid if the MediaRecorder is currently recording.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#getRoutedDevice()>
pub fn MediaRecorder::routed_device(
  self : MediaRecorder,
) -> AudioDeviceInfo? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_recorder__routed_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

///|
pub fn MediaRecorder::routed_device_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_recorder__set_audio_channels : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setAudioChannels", b"(I)V", false,
)

///|
/// Sets the number of audio channels for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setAudioChannels(int)>
pub fn MediaRecorder::set_audio_channels(
  self : MediaRecorder,
  num_channels : Int32,
) -> Unit {
  m_media_recorder__set_audio_channels.invoke_void_i32(self.0, num_channels)
}

///|
let m_media_recorder__set_audio_encoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setAudioEncoder", b"(I)V", false,
)

///|
/// Sets the audio encoder to be used for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setAudioEncoder(int)>
pub fn MediaRecorder::set_audio_encoder(
  self : MediaRecorder,
  audio_encoder : Int32,
) -> Unit {
  m_media_recorder__set_audio_encoder.invoke_void_i32(self.0, audio_encoder)
}

///|
let m_media_recorder__set_audio_encoding_bit_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setAudioEncodingBitRate", b"(I)V", false,
)

///|
/// Sets the audio encoding bit rate for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setAudioEncodingBitRate(int)>
pub fn MediaRecorder::set_audio_encoding_bit_rate(
  self : MediaRecorder,
  bit_rate : Int32,
) -> Unit {
  m_media_recorder__set_audio_encoding_bit_rate.invoke_void_i32(
    self.0,
    bit_rate,
  )
}

///|
let m_media_recorder__set_audio_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setAudioProfile", b"(Landroid/media/EncoderProfiles$AudioProfile;)V",
  false,
)

///|
/// Uses the settings from an AudioProfile for recording.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setAudioProfile(android.media.EncoderProfiles.AudioProfile)>
pub fn[T : IsEncoderProfiles_AudioProfile] MediaRecorder::set_audio_profile(
  self : MediaRecorder,
  profile : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_media_recorder__set_audio_profile.invoke_void_obj(
    self.0,
    profile.as_encoder_profiles_audio_profile().as_jobject(),
  )
}

///|
pub fn MediaRecorder::set_audio_profile_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_recorder__set_audio_sampling_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setAudioSamplingRate", b"(I)V", false,
)

///|
/// Sets the audio sampling rate for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setAudioSamplingRate(int)>
pub fn MediaRecorder::set_audio_sampling_rate(
  self : MediaRecorder,
  sampling_rate : Int32,
) -> Unit {
  m_media_recorder__set_audio_sampling_rate.invoke_void_i32(
    self.0,
    sampling_rate,
  )
}

///|
let m_media_recorder__set_audio_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setAudioSource", b"(I)V", false,
)

///|
/// Sets the audio source to be used for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setAudioSource(int)>
pub fn MediaRecorder::set_audio_source(
  self : MediaRecorder,
  audio_source : Int32,
) -> Unit {
  m_media_recorder__set_audio_source.invoke_void_i32(self.0, audio_source)
}

///|
let m_media_recorder__set_camera : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setCamera", b"(Landroid/hardware/Camera;)V",
  false,
)

///|
/// Sets a `android.hardware.Camera` to use for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setCamera(android.hardware.Camera)>
pub fn[T : @AndroidHardware.IsCamera] MediaRecorder::set_camera(
  self : MediaRecorder,
  c : T,
) -> Unit {
  m_media_recorder__set_camera.invoke_void_obj(
    self.0,
    c.as_camera().as_jobject(),
  )
}

///|
let m_media_recorder__set_capture_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setCaptureRate", b"(D)V", false,
)

///|
/// Set video frame capture rate.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setCaptureRate(double)>
pub fn MediaRecorder::set_capture_rate(
  self : MediaRecorder,
  fps : Double,
) -> Unit {
  m_media_recorder__set_capture_rate.invoke_void_f64(self.0, fps)
}

///|
let m_media_recorder__set_input_surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setInputSurface", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Configures the recorder to use a persistent surface when using SURFACE video source.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setInputSurface(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] MediaRecorder::set_input_surface(
  self : MediaRecorder,
  surface : T,
) -> Unit {
  m_media_recorder__set_input_surface.invoke_void_obj(
    self.0,
    surface.as_surface().as_jobject(),
  )
}

///|
let m_media_recorder__set_location : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setLocation", b"(FF)V", false,
)

///|
/// Set and store the geodata (latitude and longitude) in the output file.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setLocation(float,%20float)>
pub fn MediaRecorder::set_location(
  self : MediaRecorder,
  latitude : Float,
  longitude : Float,
) -> Unit {
  m_media_recorder__set_location.invoke_void_f32_f32(
    self.0,
    latitude,
    longitude,
  )
}

///|
let m_media_recorder__set_log_session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setLogSessionId", b"(Landroid/media/metrics/LogSessionId;)V",
  false,
)

///|
/// Sets the `LogSessionId` for MediaRecorder.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setLogSessionId(android.media.metrics.LogSessionId)>
pub fn[T : @AndroidMediaMetrics.IsLogSessionId] MediaRecorder::set_log_session_id(
  self : MediaRecorder,
  id : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_media_recorder__set_log_session_id.invoke_void_obj(
    self.0,
    id.as_log_session_id().as_jobject(),
  )
}

///|
pub fn MediaRecorder::set_log_session_id_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_recorder__set_max_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setMaxDuration", b"(I)V", false,
)

///|
/// Sets the maximum duration (in ms) of the recording session.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setMaxDuration(int)>
pub fn MediaRecorder::set_max_duration(
  self : MediaRecorder,
  max_duration_ms : Int32,
) -> Unit {
  m_media_recorder__set_max_duration.invoke_void_i32(self.0, max_duration_ms)
}

///|
let m_media_recorder__set_max_file_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setMaxFileSize", b"(J)V", false,
)

///|
/// Sets the maximum filesize (in bytes) of the recording session.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setMaxFileSize(long)>
pub fn MediaRecorder::set_max_file_size(
  self : MediaRecorder,
  max_filesize_bytes : Int64,
) -> Unit {
  m_media_recorder__set_max_file_size.invoke_void_i64(
    self.0,
    max_filesize_bytes,
  )
}

///|
let m_media_recorder__set_next_output_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setNextOutputFile", b"(Ljava/io/File;)V", false,
)

///|
/// Sets the next output file to be used when the maximum filesize is reached on the prior output `#setOutputFile` or `#setNextOutputFile`).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setNextOutputFile(java.io.File)>
pub fn[T : @JavaIo.IsFile] MediaRecorder::set_next_output_file(
  self : MediaRecorder,
  file : T,
) -> Unit raise @JniRuntime.JniError {
  m_media_recorder__set_next_output_file.invoke_void_obj(
    self.0,
    file.as_file().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_media_recorder__set_next_output_file_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setNextOutputFile", b"(Ljava/io/FileDescriptor;)V",
  false,
)

///|
/// Sets the next output file descriptor to be used when the maximum filesize is reached on the prior output `#setOutputFile` or `#setNextOutputFile`).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setNextOutputFile(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaRecorder::set_next_output_file_file_descriptor(
  self : MediaRecorder,
  fd : T,
) -> Unit raise @JniRuntime.JniError {
  m_media_recorder__set_next_output_file_file_descriptor.invoke_void_obj(
    self.0,
    fd.as_file_descriptor().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_media_recorder__set_on_error_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setOnErrorListener", b"(Landroid/media/MediaRecorder$OnErrorListener;)V",
  false,
)

///|
/// Register a callback to be invoked when an error occurs while recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setOnErrorListener(android.media.MediaRecorder.OnErrorListener)>
pub fn[T : IsMediaRecorder_OnErrorListener] MediaRecorder::set_on_error_listener(
  self : MediaRecorder,
  l : T,
) -> Unit {
  m_media_recorder__set_on_error_listener.invoke_void_obj(
    self.0,
    l.as_media_recorder_on_error_listener().as_jobject(),
  )
}

///|
let m_media_recorder__set_on_info_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setOnInfoListener", b"(Landroid/media/MediaRecorder$OnInfoListener;)V",
  false,
)

///|
/// Register a callback to be invoked when an informational event occurs while recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setOnInfoListener(android.media.MediaRecorder.OnInfoListener)>
pub fn[T : IsMediaRecorder_OnInfoListener] MediaRecorder::set_on_info_listener(
  self : MediaRecorder,
  listener : T,
) -> Unit {
  m_media_recorder__set_on_info_listener.invoke_void_obj(
    self.0,
    listener.as_media_recorder_on_info_listener().as_jobject(),
  )
}

///|
let m_media_recorder__set_orientation_hint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setOrientationHint", b"(I)V", false,
)

///|
/// Sets the orientation hint for output video playback.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setOrientationHint(int)>
pub fn MediaRecorder::set_orientation_hint(
  self : MediaRecorder,
  degrees : Int32,
) -> Unit {
  m_media_recorder__set_orientation_hint.invoke_void_i32(self.0, degrees)
}

///|
let m_media_recorder__set_output_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setOutputFile", b"(Ljava/lang/String;)V", false,
)

///|
/// Sets the path of the output file to be produced.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setOutputFile(java.lang.String)>
pub fn MediaRecorder::set_output_file(
  self : MediaRecorder,
  path : String,
) -> Unit {
  let args = m_media_recorder__set_output_file.borrow_args(1)
  args.set_string(0, path)
  m_media_recorder__set_output_file.invoke_void(self.0, args)
  args.drop_locals()
  m_media_recorder__set_output_file.release_args()
}

///|
let m_media_recorder__set_output_file_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setOutputFile", b"(Ljava/io/File;)V", false,
)

///|
/// Pass in the file object to be written.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setOutputFile(java.io.File)>
pub fn[T : @JavaIo.IsFile] MediaRecorder::set_output_file_file(
  self : MediaRecorder,
  file : T,
) -> Unit {
  m_media_recorder__set_output_file_file.invoke_void_obj(
    self.0,
    file.as_file().as_jobject(),
  )
}

///|
let m_media_recorder__set_output_file_file_descriptor : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setOutputFile", b"(Ljava/io/FileDescriptor;)V",
  false,
)

///|
/// Pass in the file descriptor of the file to be written.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setOutputFile(java.io.FileDescriptor)>
pub fn[T : @JavaIo.IsFileDescriptor] MediaRecorder::set_output_file_file_descriptor(
  self : MediaRecorder,
  fd : T,
) -> Unit {
  m_media_recorder__set_output_file_file_descriptor.invoke_void_obj(
    self.0,
    fd.as_file_descriptor().as_jobject(),
  )
}

///|
let m_media_recorder__set_output_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setOutputFormat", b"(I)V", false,
)

///|
/// Sets the format of the output file produced during recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setOutputFormat(int)>
pub fn MediaRecorder::set_output_format(
  self : MediaRecorder,
  output_format : Int32,
) -> Unit {
  m_media_recorder__set_output_format.invoke_void_i32(self.0, output_format)
}

///|
let m_media_recorder__set_preferred_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setPreferredDevice", b"(Landroid/media/AudioDeviceInfo;)Z",
  false,
)

///|
/// Specifies an audio device (via an `AudioDeviceInfo` object) to route the input from this MediaRecorder.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setPreferredDevice(android.media.AudioDeviceInfo)>
pub fn[T : IsAudioDeviceInfo] MediaRecorder::set_preferred_device(
  self : MediaRecorder,
  device_info : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_recorder__set_preferred_device.invoke_bool_obj(
    self.0,
    device_info.as_audio_device_info().as_jobject(),
  )
  value
}

///|
pub fn MediaRecorder::set_preferred_device_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_recorder__set_preferred_microphone_direction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setPreferredMicrophoneDirection", b"(I)Z", false,
)

///|
/// Specifies the logical microphone (for processing).
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setPreferredMicrophoneDirection(int)>
pub fn MediaRecorder::set_preferred_microphone_direction(
  self : MediaRecorder,
  direction : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_recorder__set_preferred_microphone_direction.invoke_bool_i32(
    self.0,
    direction,
  )
  value
}

///|
pub fn MediaRecorder::set_preferred_microphone_direction_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_recorder__set_preferred_microphone_field_dimension : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setPreferredMicrophoneFieldDimension", b"(F)Z",
  false,
)

///|
/// Specifies the zoom factor (i.e.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setPreferredMicrophoneFieldDimension(float)>
pub fn MediaRecorder::set_preferred_microphone_field_dimension(
  self : MediaRecorder,
  zoom : Float,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_recorder__set_preferred_microphone_field_dimension.borrow_args(
    1,
  )
  args.set_f32(0, zoom)
  let value = m_media_recorder__set_preferred_microphone_field_dimension.invoke_bool(
    self.0,
    args,
  )
  m_media_recorder__set_preferred_microphone_field_dimension.release_args()
  value
}

///|
pub fn MediaRecorder::set_preferred_microphone_field_dimension_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_recorder__set_preview_display : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setPreviewDisplay", b"(Landroid/view/Surface;)V",
  false,
)

///|
/// Sets a Surface to show a preview of recorded media (video).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setPreviewDisplay(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] MediaRecorder::set_preview_display(
  self : MediaRecorder,
  sv : T,
) -> Unit {
  m_media_recorder__set_preview_display.invoke_void_obj(
    self.0,
    sv.as_surface().as_jobject(),
  )
}

///|
let m_media_recorder__set_privacy_sensitive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setPrivacySensitive", b"(Z)V", false,
)

///|
/// Indicates that this capture request is privacy sensitive and that any concurrent capture is not permitted.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setPrivacySensitive(boolean)>
pub fn MediaRecorder::set_privacy_sensitive(
  self : MediaRecorder,
  privacy_sensitive : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_media_recorder__set_privacy_sensitive.invoke_void_bool(
    self.0,
    privacy_sensitive,
  )
}

///|
pub fn MediaRecorder::set_privacy_sensitive_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_recorder__set_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setProfile", b"(Landroid/media/CamcorderProfile;)V",
  false,
)

///|
/// Uses the settings from a CamcorderProfile object for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setProfile(android.media.CamcorderProfile)>
pub fn[T : IsCamcorderProfile] MediaRecorder::set_profile(
  self : MediaRecorder,
  profile : T,
) -> Unit {
  m_media_recorder__set_profile.invoke_void_obj(
    self.0,
    profile.as_camcorder_profile().as_jobject(),
  )
}

///|
let m_media_recorder__set_video_encoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setVideoEncoder", b"(I)V", false,
)

///|
/// Sets the video encoder to be used for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setVideoEncoder(int)>
pub fn MediaRecorder::set_video_encoder(
  self : MediaRecorder,
  video_encoder : Int32,
) -> Unit {
  m_media_recorder__set_video_encoder.invoke_void_i32(self.0, video_encoder)
}

///|
let m_media_recorder__set_video_encoding_bit_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setVideoEncodingBitRate", b"(I)V", false,
)

///|
/// Sets the video encoding bit rate for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setVideoEncodingBitRate(int)>
pub fn MediaRecorder::set_video_encoding_bit_rate(
  self : MediaRecorder,
  bit_rate : Int32,
) -> Unit {
  m_media_recorder__set_video_encoding_bit_rate.invoke_void_i32(
    self.0,
    bit_rate,
  )
}

///|
let m_media_recorder__set_video_encoding_profile_level : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setVideoEncodingProfileLevel", b"(II)V", false,
)

///|
/// Sets the desired video encoding profile and level for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setVideoEncodingProfileLevel(int,%20int)>
pub fn MediaRecorder::set_video_encoding_profile_level(
  self : MediaRecorder,
  profile : Int32,
  level : Int32,
) -> Unit {
  m_media_recorder__set_video_encoding_profile_level.invoke_void_i32_i32(
    self.0,
    profile,
    level,
  )
}

///|
let m_media_recorder__set_video_frame_rate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setVideoFrameRate", b"(I)V", false,
)

///|
/// Sets the frame rate of the video to be captured.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setVideoFrameRate(int)>
pub fn MediaRecorder::set_video_frame_rate(
  self : MediaRecorder,
  rate : Int32,
) -> Unit {
  m_media_recorder__set_video_frame_rate.invoke_void_i32(self.0, rate)
}

///|
let m_media_recorder__set_video_profile : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setVideoProfile", b"(Landroid/media/EncoderProfiles$VideoProfile;)V",
  false,
)

///|
/// Uses the settings from a VideoProfile object for recording.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setVideoProfile(android.media.EncoderProfiles.VideoProfile)>
pub fn[T : IsEncoderProfiles_VideoProfile] MediaRecorder::set_video_profile(
  self : MediaRecorder,
  profile : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_media_recorder__set_video_profile.invoke_void_obj(
    self.0,
    profile.as_encoder_profiles_video_profile().as_jobject(),
  )
}

///|
pub fn MediaRecorder::set_video_profile_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_media_recorder__set_video_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setVideoSize", b"(II)V", false,
)

///|
/// Sets the width and height of the video to be captured.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setVideoSize(int,%20int)>
pub fn MediaRecorder::set_video_size(
  self : MediaRecorder,
  width : Int32,
  height : Int32,
) -> Unit {
  m_media_recorder__set_video_size.invoke_void_i32_i32(self.0, width, height)
}

///|
let m_media_recorder__set_video_source : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"setVideoSource", b"(I)V", false,
)

///|
/// Sets the video source to be used for recording.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#setVideoSource(int)>
pub fn MediaRecorder::set_video_source(
  self : MediaRecorder,
  video_source : Int32,
) -> Unit {
  m_media_recorder__set_video_source.invoke_void_i32(self.0, video_source)
}

///|
let m_media_recorder__start : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"start", b"()V", false,
)

///|
/// Begins capturing and encoding data to the file specified with setOutputFile().
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#start()>
pub fn MediaRecorder::start(self : MediaRecorder) -> Unit {
  m_media_recorder__start.invoke_void_0(self.0)
}

///|
let m_media_recorder__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"stop", b"()V", false,
)

///|
/// Stops recording. Call this after start().
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#stop()>
pub fn MediaRecorder::stop(self : MediaRecorder) -> Unit {
  m_media_recorder__stop.invoke_void_0(self.0)
}

///|
let m_media_recorder__surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"getSurface", b"()Landroid/view/Surface;", false,
)

///|
/// Gets the surface to record from when using SURFACE video source.
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#getSurface()>
pub fn MediaRecorder::surface(self : MediaRecorder) -> @AndroidView.Surface? {
  let value = m_media_recorder__surface.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidView.Surface::from_jobject(obj))
  }
}

///|
let m_media_recorder__unregister_audio_recording_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaRecorder", b"unregisterAudioRecordingCallback", b"(Landroid/media/AudioManager$AudioRecordingCallback;)V",
  false,
)

///|
/// Unregister an audio recording callback previously registered with `#registerAudioRecordingCallback(Executor, AudioManager.AudioRecordingCallback)`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaRecorder#unregisterAudioRecordingCallback(android.media.AudioManager.AudioRecordingCallback)>
pub fn[T : IsAudioManager_AudioRecordingCallback] MediaRecorder::unregister_audio_recording_callback(
  self : MediaRecorder,
  cb : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_recorder__unregister_audio_recording_callback.invoke_void_obj(
    self.0,
    cb.as_audio_manager_audio_recording_callback().as_jobject(),
  )
}

///|
pub fn MediaRecorder::unregister_audio_recording_callback_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaRecorder::cast(
  obj : T,
) -> MediaRecorder? {
  @JniRuntime.cast(obj.as_jobject())
}
