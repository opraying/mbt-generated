///|
/// Defines the interface by which applications can receive notifications of routing changes for the associated `AudioRouting`.
/// Docs: <https://developer.android.com/reference/android/media/AudioRouting.OnRoutingChangedListener>
/// java: android.media.AudioRouting$OnRoutingChangedListener
pub struct AudioRouting_OnRoutingChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioRouting_OnRoutingChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioRouting_OnRoutingChangedListener with fn from_jobject(
  obj,
) {
  AudioRouting_OnRoutingChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioRouting_OnRoutingChangedListener with fn static_class_name() {
  Some(b"android/media/AudioRouting$OnRoutingChangedListener")
}

///|
pub impl Eq for AudioRouting_OnRoutingChangedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioRouting_OnRoutingChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioRouting_OnRoutingChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioRouting_OnRoutingChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioRouting_OnRoutingChangedListener with Eq::{equal, not_equal}

///|
pub extend AudioRouting_OnRoutingChangedListener with Hash::{hash_combine, hash}

///|
pub extend AudioRouting_OnRoutingChangedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioRouting_OnRoutingChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioRouting_OnRoutingChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioRouting_OnRoutingChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioRouting_OnRoutingChangedListener {
  fn as_audio_routing_on_routing_changed_listener(Self) -> AudioRouting_OnRoutingChangedListener
}

///|
pub impl IsAudioRouting_OnRoutingChangedListener for AudioRouting_OnRoutingChangedListener with fn as_audio_routing_on_routing_changed_listener(
  self,
) {
  self
}

///|
pub extend AudioRouting_OnRoutingChangedListener with IsAudioRouting_OnRoutingChangedListener::{
  as_audio_routing_on_routing_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AudioRouting_OnRoutingChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioRouting_OnRoutingChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_routing_on_routing_changed_listener__on_routing_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRouting$OnRoutingChangedListener", b"onRoutingChanged", b"(Landroid/media/AudioRouting;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRouting.OnRoutingChangedListener#onRoutingChanged(android.media.AudioRouting)>
pub fn[T : IsAudioRouting] AudioRouting_OnRoutingChangedListener::on_routing_changed(
  self : AudioRouting_OnRoutingChangedListener,
  router : T,
) -> Unit {
  m_audio_routing_on_routing_changed_listener__on_routing_changed.invoke_void_obj(
    self.0,
    router.as_audio_routing().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioRouting_OnRoutingChangedListener::cast(
  obj : T,
) -> AudioRouting_OnRoutingChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioRouting$OnRoutingChangedListener.onRoutingChanged`.
pub fn AudioRouting_OnRoutingChangedListener::implement(
  on_routing_changed : (AudioRouting?) -> Unit raise?,
) -> AudioRouting_OnRoutingChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioRouting$OnRoutingChangedListener"],
    (__sig, __args) => {
      if __sig == "onRoutingChanged(Landroid/media/AudioRouting;)V" &&
        __args.length() >= 1 {
        let __a0 : AudioRouting? = match __args[0] {
          None => None
          Some(obj) => Some(AudioRouting::from_jobject(obj))
        }
        on_routing_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  AudioRouting_OnRoutingChangedListener::from_jobject(__proxy)
}
