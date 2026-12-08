///|
/// Listener registered by client to be notified upon communication audio device change.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.OnCommunicationDeviceChangedListener>
/// java: android.media.AudioManager$OnCommunicationDeviceChangedListener
pub struct AudioManager_OnCommunicationDeviceChangedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnCommunicationDeviceChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnCommunicationDeviceChangedListener with fn from_jobject(
  obj,
) {
  AudioManager_OnCommunicationDeviceChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnCommunicationDeviceChangedListener with fn static_class_name() {
  Some(b"android/media/AudioManager$OnCommunicationDeviceChangedListener")
}

///|
pub impl Eq for AudioManager_OnCommunicationDeviceChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AudioManager_OnCommunicationDeviceChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioManager_OnCommunicationDeviceChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioManager_OnCommunicationDeviceChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioManager_OnCommunicationDeviceChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AudioManager_OnCommunicationDeviceChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AudioManager_OnCommunicationDeviceChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AudioManager_OnCommunicationDeviceChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioManager_OnCommunicationDeviceChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioManager_OnCommunicationDeviceChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAudioManager_OnCommunicationDeviceChangedListener {
  fn as_audio_manager_on_communication_device_changed_listener(Self) -> AudioManager_OnCommunicationDeviceChangedListener
}

///|
pub impl IsAudioManager_OnCommunicationDeviceChangedListener for AudioManager_OnCommunicationDeviceChangedListener with fn as_audio_manager_on_communication_device_changed_listener(
  self,
) {
  self
}

///|
pub extend AudioManager_OnCommunicationDeviceChangedListener with IsAudioManager_OnCommunicationDeviceChangedListener::{
  as_audio_manager_on_communication_device_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AudioManager_OnCommunicationDeviceChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioManager_OnCommunicationDeviceChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_manager_on_communication_device_changed_listener__on_communication_device_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager$OnCommunicationDeviceChangedListener", b"onCommunicationDeviceChanged",
  b"(Landroid/media/AudioDeviceInfo;)V", false,
)

///|
/// Callback method called upon communication audio device change.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.OnCommunicationDeviceChangedListener#onCommunicationDeviceChanged(android.media.AudioDeviceInfo)>
pub fn[T : IsAudioDeviceInfo] AudioManager_OnCommunicationDeviceChangedListener::on_communication_device_changed(
  self : AudioManager_OnCommunicationDeviceChangedListener,
  device : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match device {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_audio_device_info().as_jobject()
  }
  m_audio_manager_on_communication_device_changed_listener__on_communication_device_changed.invoke_void_obj(
    self.0,
    held0,
  )
}

///|
pub fn AudioManager_OnCommunicationDeviceChangedListener::on_communication_device_changed_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioManager_OnCommunicationDeviceChangedListener::cast(
  obj : T,
) -> AudioManager_OnCommunicationDeviceChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioManager$OnCommunicationDeviceChangedListener.onCommunicationDeviceChanged`.
pub fn AudioManager_OnCommunicationDeviceChangedListener::implement(
  on_communication_device_changed : (AudioDeviceInfo?) -> Unit raise?,
) -> AudioManager_OnCommunicationDeviceChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioManager$OnCommunicationDeviceChangedListener"],
    (__sig, __args) => {
      if __sig ==
        "onCommunicationDeviceChanged(Landroid/media/AudioDeviceInfo;)V" &&
        __args.length() >= 1 {
        let __a0 : AudioDeviceInfo? = match __args[0] {
          None => None
          Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
        }
        on_communication_device_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  AudioManager_OnCommunicationDeviceChangedListener::from_jobject(__proxy)
}
