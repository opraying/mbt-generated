///|
/// Defines the interface by which applications can receive notifications of routing changes for the associated `AudioRecord`.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.OnRoutingChangedListener>
/// java: android.media.AudioRecord$OnRoutingChangedListener
pub struct AudioRecord_OnRoutingChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioRecord_OnRoutingChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioRecord_OnRoutingChangedListener with fn from_jobject(
  obj,
) {
  AudioRecord_OnRoutingChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioRecord_OnRoutingChangedListener with fn static_class_name() {
  Some(b"android/media/AudioRecord$OnRoutingChangedListener")
}

///|
pub impl Eq for AudioRecord_OnRoutingChangedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AudioRecord_OnRoutingChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioRecord_OnRoutingChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioRecord_OnRoutingChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioRecord_OnRoutingChangedListener with Eq::{equal, not_equal}

///|
pub extend AudioRecord_OnRoutingChangedListener with Hash::{hash_combine, hash}

///|
pub extend AudioRecord_OnRoutingChangedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for AudioRecord_OnRoutingChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioRecord_OnRoutingChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioRecord_OnRoutingChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsAudioRecord_OnRoutingChangedListener {
  fn as_audio_record_on_routing_changed_listener(Self) -> AudioRecord_OnRoutingChangedListener
}

///|
pub impl IsAudioRecord_OnRoutingChangedListener for AudioRecord_OnRoutingChangedListener with fn as_audio_record_on_routing_changed_listener(
  self,
) {
  self
}

///|
pub extend AudioRecord_OnRoutingChangedListener with IsAudioRecord_OnRoutingChangedListener::{
  as_audio_record_on_routing_changed_listener,
}

///|
pub impl IsAudioRouting_OnRoutingChangedListener for AudioRecord_OnRoutingChangedListener with fn as_audio_routing_on_routing_changed_listener(
  self,
) {
  AudioRouting_OnRoutingChangedListener::from_jobject(self.0)
}

///|
pub extend AudioRecord_OnRoutingChangedListener with IsAudioRouting_OnRoutingChangedListener::{
  as_audio_routing_on_routing_changed_listener,
}

///|
pub impl @JavaLang.IsObject for AudioRecord_OnRoutingChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioRecord_OnRoutingChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_record_on_routing_changed_listener__on_routing_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$OnRoutingChangedListener", b"onRoutingChanged", b"(Landroid/media/AudioRecord;)V",
  false,
)

///|
/// Called when the routing of an AudioRecord changes from either and explicit or policy rerouting.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.OnRoutingChangedListener#onRoutingChanged(android.media.AudioRecord)>
pub fn[T : IsAudioRecord] AudioRecord_OnRoutingChangedListener::on_routing_changed(
  self : AudioRecord_OnRoutingChangedListener,
  audio_record : T,
) -> Unit {
  m_audio_record_on_routing_changed_listener__on_routing_changed.invoke_void_obj(
    self.0,
    audio_record.as_audio_record().as_jobject(),
  )
}

///|
let m_audio_record_on_routing_changed_listener__on_routing_changed_audio_routing : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$OnRoutingChangedListener", b"onRoutingChanged", b"(Landroid/media/AudioRouting;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.OnRoutingChangedListener#onRoutingChanged(android.media.AudioRouting)>
pub fn[T : IsAudioRouting] AudioRecord_OnRoutingChangedListener::on_routing_changed_audio_routing(
  self : AudioRecord_OnRoutingChangedListener,
  router : T,
) -> Unit {
  m_audio_record_on_routing_changed_listener__on_routing_changed_audio_routing.invoke_void_obj(
    self.0,
    router.as_audio_routing().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioRecord_OnRoutingChangedListener::cast(
  obj : T,
) -> AudioRecord_OnRoutingChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioRecord$OnRoutingChangedListener.onRoutingChanged`.
pub fn AudioRecord_OnRoutingChangedListener::implement(
  on_routing_changed : (AudioRecord?) -> Unit raise?,
) -> AudioRecord_OnRoutingChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioRecord$OnRoutingChangedListener"],
    (__sig, __args) => {
      if __sig == "onRoutingChanged(Landroid/media/AudioRecord;)V" &&
        __args.length() >= 1 {
        let __a0 : AudioRecord? = match __args[0] {
          None => None
          Some(obj) => Some(AudioRecord::from_jobject(obj))
        }
        on_routing_changed(__a0)
        None
      } else {
        None
      }
    },
  )
  AudioRecord_OnRoutingChangedListener::from_jobject(__proxy)
}
