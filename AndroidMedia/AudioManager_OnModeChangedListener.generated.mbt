///|
/// Interface definition of a callback that is notified when the audio mode changes
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.OnModeChangedListener>
/// java: android.media.AudioManager$OnModeChangedListener
pub struct AudioManager_OnModeChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnModeChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnModeChangedListener with fn from_jobject(
  obj,
) {
  AudioManager_OnModeChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnModeChangedListener with fn static_class_name() {
  Some(b"android/media/AudioManager$OnModeChangedListener")
}

///|
pub impl Eq for AudioManager_OnModeChangedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioManager_OnModeChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioManager_OnModeChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioManager_OnModeChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioManager_OnModeChangedListener with Eq::{equal, not_equal}

///|
pub extend AudioManager_OnModeChangedListener with Hash::{hash_combine, hash}

///|
pub extend AudioManager_OnModeChangedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioManager_OnModeChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioManager_OnModeChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioManager_OnModeChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioManager_OnModeChangedListener {
  fn as_audio_manager_on_mode_changed_listener(Self) -> AudioManager_OnModeChangedListener
}

///|
pub impl IsAudioManager_OnModeChangedListener for AudioManager_OnModeChangedListener with fn as_audio_manager_on_mode_changed_listener(
  self,
) {
  self
}

///|
pub extend AudioManager_OnModeChangedListener with IsAudioManager_OnModeChangedListener::{
  as_audio_manager_on_mode_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AudioManager_OnModeChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioManager_OnModeChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_manager_on_mode_changed_listener__on_mode_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager$OnModeChangedListener", b"onModeChanged", b"(I)V",
  false,
)

///|
/// Called on the listener to indicate that the audio mode has changed
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.OnModeChangedListener#onModeChanged(int)>
pub fn AudioManager_OnModeChangedListener::on_mode_changed(
  self : AudioManager_OnModeChangedListener,
  mode : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_audio_manager_on_mode_changed_listener__on_mode_changed.invoke_void_i32(
    self.0,
    mode,
  )
}

///|
pub fn AudioManager_OnModeChangedListener::on_mode_changed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioManager_OnModeChangedListener::cast(
  obj : T,
) -> AudioManager_OnModeChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioManager$OnModeChangedListener.onModeChanged`.
pub fn AudioManager_OnModeChangedListener::implement(
  on_mode_changed : (Int32) -> Unit raise?,
) -> AudioManager_OnModeChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioManager$OnModeChangedListener"],
    (__sig, __args) => {
      if __sig == "onModeChanged(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_mode_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  AudioManager_OnModeChangedListener::from_jobject(__proxy)
}
