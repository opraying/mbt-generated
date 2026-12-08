///|
/// Interface for receiving update notifications about the playback activity on the system.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.AudioPlaybackCallback>
/// java: android.media.AudioManager$AudioPlaybackCallback
pub struct AudioManager_AudioPlaybackCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioManager_AudioPlaybackCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_AudioPlaybackCallback with fn from_jobject(
  obj,
) {
  AudioManager_AudioPlaybackCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_AudioPlaybackCallback with fn static_class_name() {
  Some(b"android/media/AudioManager$AudioPlaybackCallback")
}

///|
pub impl Eq for AudioManager_AudioPlaybackCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioManager_AudioPlaybackCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioManager_AudioPlaybackCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioManager_AudioPlaybackCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioManager_AudioPlaybackCallback with Eq::{equal, not_equal}

///|
pub extend AudioManager_AudioPlaybackCallback with Hash::{hash_combine, hash}

///|
pub extend AudioManager_AudioPlaybackCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioManager_AudioPlaybackCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioManager_AudioPlaybackCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioManager_AudioPlaybackCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioManager_AudioPlaybackCallback {
  fn as_audio_manager_audio_playback_callback(Self) -> AudioManager_AudioPlaybackCallback
}

///|
pub impl IsAudioManager_AudioPlaybackCallback for AudioManager_AudioPlaybackCallback with fn as_audio_manager_audio_playback_callback(
  self,
) {
  self
}

///|
pub extend AudioManager_AudioPlaybackCallback with IsAudioManager_AudioPlaybackCallback::{
  as_audio_manager_audio_playback_callback,
}

///|
pub impl @JavaLang.IsObject for AudioManager_AudioPlaybackCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioManager_AudioPlaybackCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_manager_audio_playback_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager$AudioPlaybackCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.AudioPlaybackCallback#AudioPlaybackCallback()>
pub fn AudioManager_AudioPlaybackCallback::new() -> AudioManager_AudioPlaybackCallback {
  let made = m_audio_manager_audio_playback_callback__new.invoke_new_0()
  match made {
    Some(obj) => AudioManager_AudioPlaybackCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioManager_AudioPlaybackCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_audio_manager_audio_playback_callback__on_playback_config_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager$AudioPlaybackCallback", b"onPlaybackConfigChanged",
  b"(Ljava/util/List;)V", false,
)

///|
/// Called whenever the playback activity and configuration has changed.
/// signature: (Ljava/util/List<Landroid/media/AudioPlaybackConfiguration;>;)V
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.AudioPlaybackCallback#onPlaybackConfigChanged(java.util.List)>
pub fn[T : @JavaUtil.IsList] AudioManager_AudioPlaybackCallback::on_playback_config_changed(
  self : AudioManager_AudioPlaybackCallback,
  configs : T,
) -> Unit {
  m_audio_manager_audio_playback_callback__on_playback_config_changed.invoke_void_obj(
    self.0,
    configs.as_list().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioManager_AudioPlaybackCallback::cast(
  obj : T,
) -> AudioManager_AudioPlaybackCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
