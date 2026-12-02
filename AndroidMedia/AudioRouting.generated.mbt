/// AudioRouting defines an interface for controlling routing and routing notifications in AudioTrack and AudioRecord objects.
/// Docs: <https://developer.android.com/reference/android/media/AudioRouting>
/// java: android.media.AudioRouting
pub struct AudioRouting(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for AudioRouting with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for AudioRouting with from_jobject(obj) {
  AudioRouting(obj)
}

pub impl @JniRuntime.JavaObject for AudioRouting with static_class_name() {
  Some(b"android/media/AudioRouting")
}

pub impl Eq for AudioRouting with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for AudioRouting with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for AudioRouting with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend AudioRouting with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend AudioRouting with Eq::{equal, not_equal}

pub extend AudioRouting with Hash::{hash_combine, hash}

pub extend AudioRouting with Show::{output, to_string}

pub impl @debug.Debug for AudioRouting with to_repr(self) {
  @debug.Repr::opaque_("AudioRouting", @debug.Repr::literal(self.0.to_string()))
}

pub extend AudioRouting with @debug.Debug::{to_repr}

pub(open) trait IsAudioRouting {
  as_audio_routing(Self) -> AudioRouting
}

pub impl IsAudioRouting for AudioRouting with as_audio_routing(self) {
  self
}

pub extend AudioRouting with IsAudioRouting::{as_audio_routing}

pub impl @JavaLang.IsObject for AudioRouting with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend AudioRouting with @JavaLang.IsObject::{as_object}

let m_audio_routing__add_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioRouting", b"addOnRoutingChangedListener", b"(Landroid/media/AudioRouting$OnRoutingChangedListener;Landroid/os/Handler;)V", false)
/// Adds an `AudioRouting.OnRoutingChangedListener` to receive notifications of routing changes on this AudioTrack/AudioRecord.
/// Docs: <https://developer.android.com/reference/android/media/AudioRouting#addOnRoutingChangedListener(android.media.AudioRouting.OnRoutingChangedListener,%20android.os.Handler)>
pub fn[T0 : IsAudioRouting_OnRoutingChangedListener, T1 : @AndroidOs.IsHandler] AudioRouting::add_on_routing_changed_listener(self : AudioRouting, listener : T0, handler : T1) -> Unit {
  let args = m_audio_routing__add_on_routing_changed_listener.borrow_args(2)
  let held0 = listener.as_audio_routing_on_routing_changed_listener().as_jobject()
  args.set_obj(0, held0)
  let held1 = handler.as_handler().as_jobject()
  args.set_obj(1, held1)
  m_audio_routing__add_on_routing_changed_listener.invoke_void(self.0, args)
  m_audio_routing__add_on_routing_changed_listener.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

let m_audio_routing__preferred_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioRouting", b"getPreferredDevice", b"()Landroid/media/AudioDeviceInfo;", false)
/// Returns the selected output/input specified by `#setPreferredDevice`.
/// Docs: <https://developer.android.com/reference/android/media/AudioRouting#getPreferredDevice()>
pub fn AudioRouting::preferred_device(self : AudioRouting) -> AudioDeviceInfo? {
  let value = m_audio_routing__preferred_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

let m_audio_routing__remove_on_routing_changed_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioRouting", b"removeOnRoutingChangedListener", b"(Landroid/media/AudioRouting$OnRoutingChangedListener;)V", false)
/// Removes an `AudioRouting.OnRoutingChangedListener` which has been previously added to receive rerouting notifications.
/// Docs: <https://developer.android.com/reference/android/media/AudioRouting#removeOnRoutingChangedListener(android.media.AudioRouting.OnRoutingChangedListener)>
pub fn[T : IsAudioRouting_OnRoutingChangedListener] AudioRouting::remove_on_routing_changed_listener(self : AudioRouting, listener : T) -> Unit {
  m_audio_routing__remove_on_routing_changed_listener.invoke_void_obj(self.0, listener.as_audio_routing_on_routing_changed_listener().as_jobject())
}

let m_audio_routing__routed_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioRouting", b"getRoutedDevice", b"()Landroid/media/AudioDeviceInfo;", false)
/// Returns an `AudioDeviceInfo` identifying the current routing of this AudioTrack/AudioRecord.
/// Docs: <https://developer.android.com/reference/android/media/AudioRouting#getRoutedDevice()>
pub fn AudioRouting::routed_device(self : AudioRouting) -> AudioDeviceInfo? {
  let value = m_audio_routing__routed_device.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(AudioDeviceInfo::from_jobject(obj))
  }
}

let m_audio_routing__set_preferred_device : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/AudioRouting", b"setPreferredDevice", b"(Landroid/media/AudioDeviceInfo;)Z", false)
/// Specifies an audio device (via an `AudioDeviceInfo` object) to route the output/input to/from.
/// Docs: <https://developer.android.com/reference/android/media/AudioRouting#setPreferredDevice(android.media.AudioDeviceInfo)>
pub fn[T : IsAudioDeviceInfo] AudioRouting::set_preferred_device(self : AudioRouting, device_info : T) -> Bool {
  let value = m_audio_routing__set_preferred_device.invoke_bool_obj(self.0, device_info.as_audio_device_info().as_jobject())
  value
}

pub fn[T : @JniRuntime.JavaObject] AudioRouting::cast(obj : T) -> AudioRouting? {
  @JniRuntime.cast(obj.as_jobject())
}

