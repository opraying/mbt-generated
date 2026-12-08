///|
/// Interface for receiving update notifications about the recording configuration.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.AudioRecordingCallback>
/// java: android.media.AudioManager$AudioRecordingCallback
pub struct AudioManager_AudioRecordingCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioManager_AudioRecordingCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_AudioRecordingCallback with fn from_jobject(
  obj,
) {
  AudioManager_AudioRecordingCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_AudioRecordingCallback with fn static_class_name() {
  Some(b"android/media/AudioManager$AudioRecordingCallback")
}

///|
pub impl Eq for AudioManager_AudioRecordingCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioManager_AudioRecordingCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioManager_AudioRecordingCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioManager_AudioRecordingCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioManager_AudioRecordingCallback with Eq::{equal, not_equal}

///|
pub extend AudioManager_AudioRecordingCallback with Hash::{hash_combine, hash}

///|
pub extend AudioManager_AudioRecordingCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioManager_AudioRecordingCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioManager_AudioRecordingCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioManager_AudioRecordingCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioManager_AudioRecordingCallback {
  fn as_audio_manager_audio_recording_callback(Self) -> AudioManager_AudioRecordingCallback
}

///|
pub impl IsAudioManager_AudioRecordingCallback for AudioManager_AudioRecordingCallback with fn as_audio_manager_audio_recording_callback(
  self,
) {
  self
}

///|
pub extend AudioManager_AudioRecordingCallback with IsAudioManager_AudioRecordingCallback::{
  as_audio_manager_audio_recording_callback,
}

///|
pub impl @JavaLang.IsObject for AudioManager_AudioRecordingCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioManager_AudioRecordingCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_manager_audio_recording_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager$AudioRecordingCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.AudioRecordingCallback#AudioRecordingCallback()>
pub fn AudioManager_AudioRecordingCallback::new() -> AudioManager_AudioRecordingCallback {
  let made = m_audio_manager_audio_recording_callback__new.invoke_new_0()
  match made {
    Some(obj) => AudioManager_AudioRecordingCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioManager_AudioRecordingCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_audio_manager_audio_recording_callback__on_recording_config_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager$AudioRecordingCallback", b"onRecordingConfigChanged",
  b"(Ljava/util/List;)V", false,
)

///|
/// Called whenever the device recording configuration has changed.
/// signature: (Ljava/util/List<Landroid/media/AudioRecordingConfiguration;>;)V
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.AudioRecordingCallback#onRecordingConfigChanged(java.util.List)>
pub fn[T : @JavaUtil.IsList] AudioManager_AudioRecordingCallback::on_recording_config_changed(
  self : AudioManager_AudioRecordingCallback,
  configs : T,
) -> Unit {
  m_audio_manager_audio_recording_callback__on_recording_config_changed.invoke_void_obj(
    self.0,
    configs.as_list().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioManager_AudioRecordingCallback::cast(
  obj : T,
) -> AudioManager_AudioRecordingCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
