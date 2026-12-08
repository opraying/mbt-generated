///|
/// AudioDeviceCallback defines the mechanism by which applications can receive notifications of audio device connection and disconnection events.
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceCallback>
/// java: android.media.AudioDeviceCallback
pub struct AudioDeviceCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioDeviceCallback with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioDeviceCallback with fn from_jobject(
  obj,
) {
  AudioDeviceCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioDeviceCallback with fn static_class_name() {
  Some(b"android/media/AudioDeviceCallback")
}

///|
pub impl Eq for AudioDeviceCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioDeviceCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioDeviceCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioDeviceCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioDeviceCallback with Eq::{equal, not_equal}

///|
pub extend AudioDeviceCallback with Hash::{hash_combine, hash}

///|
pub extend AudioDeviceCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioDeviceCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AudioDeviceCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioDeviceCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioDeviceCallback {
  fn as_audio_device_callback(Self) -> AudioDeviceCallback
}

///|
pub impl IsAudioDeviceCallback for AudioDeviceCallback with fn as_audio_device_callback(
  self,
) {
  self
}

///|
pub extend AudioDeviceCallback with IsAudioDeviceCallback::{
  as_audio_device_callback,
}

///|
pub impl @JavaLang.IsObject for AudioDeviceCallback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioDeviceCallback with @JavaLang.IsObject::{as_object}

///|
let m_audio_device_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceCallback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceCallback#AudioDeviceCallback()>
pub fn AudioDeviceCallback::new() -> AudioDeviceCallback {
  let made = m_audio_device_callback__new.invoke_new_0()
  match made {
    Some(obj) => AudioDeviceCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AudioDeviceCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_audio_device_callback__on_audio_devices_added : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceCallback", b"onAudioDevicesAdded", b"([Landroid/media/AudioDeviceInfo;)V",
  false,
)

///|
/// Called by the `AudioManager` to indicate that one or more audio devices have been connected.
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceCallback#onAudioDevicesAdded(android.media.AudioDeviceInfo[])>
pub fn AudioDeviceCallback::on_audio_devices_added(
  self : AudioDeviceCallback,
  added_devices : @JniRuntime.JObjectArray[AudioDeviceInfo],
) -> Unit {
  m_audio_device_callback__on_audio_devices_added.invoke_void_obj(
    self.0,
    added_devices.as_jobject(),
  )
}

///|
let m_audio_device_callback__on_audio_devices_removed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioDeviceCallback", b"onAudioDevicesRemoved", b"([Landroid/media/AudioDeviceInfo;)V",
  false,
)

///|
/// Called by the `AudioManager` to indicate that one or more audio devices have been disconnected.
/// Docs: <https://developer.android.com/reference/android/media/AudioDeviceCallback#onAudioDevicesRemoved(android.media.AudioDeviceInfo[])>
pub fn AudioDeviceCallback::on_audio_devices_removed(
  self : AudioDeviceCallback,
  removed_devices : @JniRuntime.JObjectArray[AudioDeviceInfo],
) -> Unit {
  m_audio_device_callback__on_audio_devices_removed.invoke_void_obj(
    self.0,
    removed_devices.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioDeviceCallback::cast(
  obj : T,
) -> AudioDeviceCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
