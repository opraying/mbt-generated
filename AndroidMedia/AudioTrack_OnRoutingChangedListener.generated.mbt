///|
/// Defines the interface by which applications can receive notifications of routing changes for the associated `AudioTrack`.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.OnRoutingChangedListener>
/// java: android.media.AudioTrack$OnRoutingChangedListener
pub struct AudioTrack_OnRoutingChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioTrack_OnRoutingChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack_OnRoutingChangedListener with fn from_jobject(
  obj,
) {
  AudioTrack_OnRoutingChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack_OnRoutingChangedListener with fn static_class_name() {
  Some(b"android/media/AudioTrack$OnRoutingChangedListener")
}

///|
pub impl Eq for AudioTrack_OnRoutingChangedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioTrack_OnRoutingChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioTrack_OnRoutingChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioTrack_OnRoutingChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioTrack_OnRoutingChangedListener with Eq::{equal, not_equal}

///|
pub extend AudioTrack_OnRoutingChangedListener with Hash::{hash_combine, hash}

///|
pub extend AudioTrack_OnRoutingChangedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioTrack_OnRoutingChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioTrack_OnRoutingChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioTrack_OnRoutingChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioTrack_OnRoutingChangedListener {
  fn as_audio_track_on_routing_changed_listener(Self) -> AudioTrack_OnRoutingChangedListener
}

///|
pub impl IsAudioTrack_OnRoutingChangedListener for AudioTrack_OnRoutingChangedListener with fn as_audio_track_on_routing_changed_listener(
  self,
) {
  self
}

///|
pub extend AudioTrack_OnRoutingChangedListener with IsAudioTrack_OnRoutingChangedListener::{
  as_audio_track_on_routing_changed_listener,
}

///|
pub impl IsAudioRouting_OnRoutingChangedListener for AudioTrack_OnRoutingChangedListener with fn as_audio_routing_on_routing_changed_listener(
  self,
) {
  AudioRouting_OnRoutingChangedListener::from_jobject(self.0)
}

///|
pub extend AudioTrack_OnRoutingChangedListener with IsAudioRouting_OnRoutingChangedListener::{
  as_audio_routing_on_routing_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AudioTrack_OnRoutingChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioTrack_OnRoutingChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_track_on_routing_changed_listener__on_routing_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$OnRoutingChangedListener", b"onRoutingChanged", b"(Landroid/media/AudioTrack;)V",
  false,
)

///|
/// Called when the routing of an AudioTrack changes from either and explicit or policy rerouting.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.OnRoutingChangedListener#onRoutingChanged(android.media.AudioTrack)>
pub fn[T : IsAudioTrack] AudioTrack_OnRoutingChangedListener::on_routing_changed(
  self : AudioTrack_OnRoutingChangedListener,
  audio_track : T,
) -> Unit {
  m_audio_track_on_routing_changed_listener__on_routing_changed.invoke_void_obj(
    self.0,
    audio_track.as_audio_track().as_jobject(),
  )
}

///|
let m_audio_track_on_routing_changed_listener__on_routing_changed_audio_routing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$OnRoutingChangedListener", b"onRoutingChanged", b"(Landroid/media/AudioRouting;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.OnRoutingChangedListener#onRoutingChanged(android.media.AudioRouting)>
pub fn[T : IsAudioRouting] AudioTrack_OnRoutingChangedListener::on_routing_changed_audio_routing(
  self : AudioTrack_OnRoutingChangedListener,
  router : T,
) -> Unit {
  m_audio_track_on_routing_changed_listener__on_routing_changed_audio_routing.invoke_void_obj(
    self.0,
    router.as_audio_routing().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioTrack_OnRoutingChangedListener::cast(
  obj : T,
) -> AudioTrack_OnRoutingChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioTrack$OnRoutingChangedListener.onRoutingChanged`.
pub fn AudioTrack_OnRoutingChangedListener::implement(
  on_routing_changed : (AudioTrack?) -> Unit raise?,
) -> AudioTrack_OnRoutingChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioTrack$OnRoutingChangedListener"],
    (__sig, __args) => {
      if __sig == "onRoutingChanged(Landroid/media/AudioTrack;)V" &&
        __args.length() >= 1 {
        let __a0 : AudioTrack? = match __args[0] {
          None => None
          Some(obj) => Some(AudioTrack::from_jobject(obj))
        }
        on_routing_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  AudioTrack_OnRoutingChangedListener::from_jobject(__proxy)
}
