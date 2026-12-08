///|
/// Interface definition for a callback to be invoked when an AudioRecord has reached a notification marker set by `AudioRecord#setNotificationMarkerPosition(int)` or for periodic updates
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.OnRecordPositionUpdateListener>
/// java: android.media.AudioRecord$OnRecordPositionUpdateListener
pub struct AudioRecord_OnRecordPositionUpdateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioRecord_OnRecordPositionUpdateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioRecord_OnRecordPositionUpdateListener with fn from_jobject(
  obj,
) {
  AudioRecord_OnRecordPositionUpdateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioRecord_OnRecordPositionUpdateListener with fn static_class_name() {
  Some(b"android/media/AudioRecord$OnRecordPositionUpdateListener")
}

///|
pub impl Eq for AudioRecord_OnRecordPositionUpdateListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AudioRecord_OnRecordPositionUpdateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioRecord_OnRecordPositionUpdateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioRecord_OnRecordPositionUpdateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioRecord_OnRecordPositionUpdateListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AudioRecord_OnRecordPositionUpdateListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AudioRecord_OnRecordPositionUpdateListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AudioRecord_OnRecordPositionUpdateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioRecord_OnRecordPositionUpdateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioRecord_OnRecordPositionUpdateListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAudioRecord_OnRecordPositionUpdateListener {
  fn as_audio_record_on_record_position_update_listener(Self) -> AudioRecord_OnRecordPositionUpdateListener
}

///|
pub impl IsAudioRecord_OnRecordPositionUpdateListener for AudioRecord_OnRecordPositionUpdateListener with fn as_audio_record_on_record_position_update_listener(
  self,
) {
  self
}

///|
pub extend AudioRecord_OnRecordPositionUpdateListener with IsAudioRecord_OnRecordPositionUpdateListener::{
  as_audio_record_on_record_position_update_listener,
}

///|
pub impl @JavaLang.IsObject for AudioRecord_OnRecordPositionUpdateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioRecord_OnRecordPositionUpdateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_record_on_record_position_update_listener__on_marker_reached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$OnRecordPositionUpdateListener", b"onMarkerReached",
  b"(Landroid/media/AudioRecord;)V", false,
)

///|
/// Called on the listener to notify it that the previously set marker has been reached by the recording head.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.OnRecordPositionUpdateListener#onMarkerReached(android.media.AudioRecord)>
pub fn[T : IsAudioRecord] AudioRecord_OnRecordPositionUpdateListener::on_marker_reached(
  self : AudioRecord_OnRecordPositionUpdateListener,
  recorder : T,
) -> Unit {
  m_audio_record_on_record_position_update_listener__on_marker_reached.invoke_void_obj(
    self.0,
    recorder.as_audio_record().as_jobject(),
  )
}

///|
let m_audio_record_on_record_position_update_listener__on_periodic_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioRecord$OnRecordPositionUpdateListener", b"onPeriodicNotification",
  b"(Landroid/media/AudioRecord;)V", false,
)

///|
/// Called on the listener to periodically notify it that the record head has reached a multiple of the notification period.
/// Docs: <https://developer.android.com/reference/android/media/AudioRecord.OnRecordPositionUpdateListener#onPeriodicNotification(android.media.AudioRecord)>
pub fn[T : IsAudioRecord] AudioRecord_OnRecordPositionUpdateListener::on_periodic_notification(
  self : AudioRecord_OnRecordPositionUpdateListener,
  recorder : T,
) -> Unit {
  m_audio_record_on_record_position_update_listener__on_periodic_notification.invoke_void_obj(
    self.0,
    recorder.as_audio_record().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioRecord_OnRecordPositionUpdateListener::cast(
  obj : T,
) -> AudioRecord_OnRecordPositionUpdateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioRecord$OnRecordPositionUpdateListener`.
pub fn AudioRecord_OnRecordPositionUpdateListener::implement(
  on_marker_reached? : (AudioRecord?) -> Unit raise?,
  on_periodic_notification? : (AudioRecord?) -> Unit raise?,
) -> AudioRecord_OnRecordPositionUpdateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioRecord$OnRecordPositionUpdateListener"],
    (__sig, __args) => {
      if __sig == "onMarkerReached(Landroid/media/AudioRecord;)V" &&
        __args.length() >= 1 {
        match on_marker_reached {
          None => None
          Some(__cb) => {
            let __a0 : AudioRecord? = match __args[0] {
              None => None
              Some(obj) => Some(AudioRecord::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onPeriodicNotification(Landroid/media/AudioRecord;)V" &&
        __args.length() >= 1 {
        match on_periodic_notification {
          None => None
          Some(__cb) => {
            let __a0 : AudioRecord? = match __args[0] {
              None => None
              Some(obj) => Some(AudioRecord::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  AudioRecord_OnRecordPositionUpdateListener::from_jobject(__proxy)
}
