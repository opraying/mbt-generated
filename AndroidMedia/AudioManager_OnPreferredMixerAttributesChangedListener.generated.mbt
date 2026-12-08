///|
/// Interface to be notified of changes in the preferred mixer attributes.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.OnPreferredMixerAttributesChangedListener>
/// java: android.media.AudioManager$OnPreferredMixerAttributesChangedListener
pub struct AudioManager_OnPreferredMixerAttributesChangedListener(
  @JniRuntime.JObject,
)

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnPreferredMixerAttributesChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnPreferredMixerAttributesChangedListener with fn from_jobject(
  obj,
) {
  AudioManager_OnPreferredMixerAttributesChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioManager_OnPreferredMixerAttributesChangedListener with fn static_class_name() {
  Some(b"android/media/AudioManager$OnPreferredMixerAttributesChangedListener")
}

///|
pub impl Eq for AudioManager_OnPreferredMixerAttributesChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AudioManager_OnPreferredMixerAttributesChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioManager_OnPreferredMixerAttributesChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioManager_OnPreferredMixerAttributesChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioManager_OnPreferredMixerAttributesChangedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AudioManager_OnPreferredMixerAttributesChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AudioManager_OnPreferredMixerAttributesChangedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AudioManager_OnPreferredMixerAttributesChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioManager_OnPreferredMixerAttributesChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioManager_OnPreferredMixerAttributesChangedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAudioManager_OnPreferredMixerAttributesChangedListener {
  fn as_audio_manager_on_preferred_mixer_attributes_changed_listener(Self) -> AudioManager_OnPreferredMixerAttributesChangedListener
}

///|
pub impl IsAudioManager_OnPreferredMixerAttributesChangedListener for AudioManager_OnPreferredMixerAttributesChangedListener with fn as_audio_manager_on_preferred_mixer_attributes_changed_listener(
  self,
) {
  self
}

///|
pub extend AudioManager_OnPreferredMixerAttributesChangedListener with IsAudioManager_OnPreferredMixerAttributesChangedListener::{
  as_audio_manager_on_preferred_mixer_attributes_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AudioManager_OnPreferredMixerAttributesChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioManager_OnPreferredMixerAttributesChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_manager_on_preferred_mixer_attributes_changed_listener__on_preferred_mixer_attributes_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioManager$OnPreferredMixerAttributesChangedListener", b"onPreferredMixerAttributesChanged",
  b"(Landroid/media/AudioAttributes;Landroid/media/AudioDeviceInfo;Landroid/media/AudioMixerAttributes;)V",
  false,
)

///|
/// Called on the listener to indicate that the preferred mixer attributes for the audio attributes over the given device has changed.
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/AudioManager.OnPreferredMixerAttributesChangedListener#onPreferredMixerAttributesChanged(android.media.AudioAttributes,%20android.media.AudioDeviceInfo,%20android.media.AudioMixerAttributes)>
pub fn[
  T0 : IsAudioAttributes,
  T1 : IsAudioDeviceInfo,
  T2 : IsAudioMixerAttributes,
] AudioManager_OnPreferredMixerAttributesChangedListener::on_preferred_mixer_attributes_changed(
  self : AudioManager_OnPreferredMixerAttributesChangedListener,
  attributes : T0,
  device : T1,
  mixer_attributes : T2?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_audio_manager_on_preferred_mixer_attributes_changed_listener__on_preferred_mixer_attributes_changed.borrow_args(
    3,
  )
  let held0 = attributes.as_audio_attributes().as_jobject()
  args.set_obj(0, held0)
  let held1 = device.as_audio_device_info().as_jobject()
  args.set_obj(1, held1)
  let held2 = match mixer_attributes {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_audio_mixer_attributes().as_jobject()
  }
  args.set_obj(2, held2)
  m_audio_manager_on_preferred_mixer_attributes_changed_listener__on_preferred_mixer_attributes_changed.invoke_void(
    self.0,
    args,
  )
  m_audio_manager_on_preferred_mixer_attributes_changed_listener__on_preferred_mixer_attributes_changed.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn AudioManager_OnPreferredMixerAttributesChangedListener::on_preferred_mixer_attributes_changed_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioManager_OnPreferredMixerAttributesChangedListener::cast(
  obj : T,
) -> AudioManager_OnPreferredMixerAttributesChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioManager$OnPreferredMixerAttributesChangedListener.onPreferredMixerAttributesChanged`.
pub fn AudioManager_OnPreferredMixerAttributesChangedListener::implement(
  on_preferred_mixer_attributes_changed : (
    AudioAttributes,
    AudioDeviceInfo,
    AudioMixerAttributes?,
  ) -> Unit raise?,
) -> AudioManager_OnPreferredMixerAttributesChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioManager$OnPreferredMixerAttributesChangedListener"],
    (__sig, __args) => {
      if __sig ==
        "onPreferredMixerAttributesChanged(Landroid/media/AudioAttributes;Landroid/media/AudioDeviceInfo;Landroid/media/AudioMixerAttributes;)V" &&
        __args.length() >= 3 {
        let __a0 : AudioAttributes = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            AudioAttributes::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => AudioAttributes::from_jobject(obj)
        }
        let __a1 : AudioDeviceInfo = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            AudioDeviceInfo::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => AudioDeviceInfo::from_jobject(obj)
        }
        let __a2 : AudioMixerAttributes? = match __args[2] {
          None => None
          Some(obj) => Some(AudioMixerAttributes::from_jobject(obj))
        }
        on_preferred_mixer_attributes_changed(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  AudioManager_OnPreferredMixerAttributesChangedListener::from_jobject(__proxy)
}
