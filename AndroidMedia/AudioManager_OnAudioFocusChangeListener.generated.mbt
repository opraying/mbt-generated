///|
/// Interface definition for a callback to be invoked when the audio focus of the system is updated.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.OnAudioFocusChangeListener>
/// java: android.media.AudioManager$OnAudioFocusChangeListener
pub struct AudioManager_OnAudioFocusChangeListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnAudioFocusChangeListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnAudioFocusChangeListener with fn from_jobject(
  obj,
) {
  AudioManager_OnAudioFocusChangeListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnAudioFocusChangeListener with fn static_class_name() {
  Some(b"android/media/AudioManager$OnAudioFocusChangeListener")
}

///|
pub impl Eq for AudioManager_OnAudioFocusChangeListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AudioManager_OnAudioFocusChangeListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioManager_OnAudioFocusChangeListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioManager_OnAudioFocusChangeListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioManager_OnAudioFocusChangeListener with Eq::{equal, not_equal}

///|
pub extend AudioManager_OnAudioFocusChangeListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AudioManager_OnAudioFocusChangeListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AudioManager_OnAudioFocusChangeListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioManager_OnAudioFocusChangeListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioManager_OnAudioFocusChangeListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioManager_OnAudioFocusChangeListener {
  fn as_audio_manager_on_audio_focus_change_listener(Self) -> AudioManager_OnAudioFocusChangeListener
}

///|
pub impl IsAudioManager_OnAudioFocusChangeListener for AudioManager_OnAudioFocusChangeListener with fn as_audio_manager_on_audio_focus_change_listener(
  self,
) {
  self
}

///|
pub extend AudioManager_OnAudioFocusChangeListener with IsAudioManager_OnAudioFocusChangeListener::{
  as_audio_manager_on_audio_focus_change_listener,
}

///|
pub impl @JavaLang.IsObject for AudioManager_OnAudioFocusChangeListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioManager_OnAudioFocusChangeListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_manager_on_audio_focus_change_listener__on_audio_focus_change : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager$OnAudioFocusChangeListener", b"onAudioFocusChange",
  b"(I)V", false,
)

///|
/// Called on the listener to notify it the audio focus for this listener has been changed.
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.OnAudioFocusChangeListener#onAudioFocusChange(int)>
pub fn AudioManager_OnAudioFocusChangeListener::on_audio_focus_change(
  self : AudioManager_OnAudioFocusChangeListener,
  focus_change : Int32,
) -> Unit {
  m_audio_manager_on_audio_focus_change_listener__on_audio_focus_change.invoke_void_i32(
    self.0,
    focus_change,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioManager_OnAudioFocusChangeListener::cast(
  obj : T,
) -> AudioManager_OnAudioFocusChangeListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioManager$OnAudioFocusChangeListener.onAudioFocusChange`.
pub fn AudioManager_OnAudioFocusChangeListener::implement(
  on_audio_focus_change : (Int32) -> Unit raise?,
) -> AudioManager_OnAudioFocusChangeListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioManager$OnAudioFocusChangeListener"],
    (__sig, __args) => {
      if __sig == "onAudioFocusChange(I)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        on_audio_focus_change(__a0)
        None
      } else {
        None
      }
    },
  )
  AudioManager_OnAudioFocusChangeListener::from_jobject(__proxy)
}
