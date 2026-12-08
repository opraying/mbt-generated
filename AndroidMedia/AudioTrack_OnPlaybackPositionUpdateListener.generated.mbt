///|
/// Interface definition for a callback to be invoked when the playback head position of an AudioTrack has reached a notification marker or has increased by a certain period.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.OnPlaybackPositionUpdateListener>
/// java: android.media.AudioTrack$OnPlaybackPositionUpdateListener
pub struct AudioTrack_OnPlaybackPositionUpdateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AudioTrack_OnPlaybackPositionUpdateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack_OnPlaybackPositionUpdateListener with fn from_jobject(
  obj,
) {
  AudioTrack_OnPlaybackPositionUpdateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for AudioTrack_OnPlaybackPositionUpdateListener with fn static_class_name() {
  Some(b"android/media/AudioTrack$OnPlaybackPositionUpdateListener")
}

///|
pub impl Eq for AudioTrack_OnPlaybackPositionUpdateListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AudioTrack_OnPlaybackPositionUpdateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AudioTrack_OnPlaybackPositionUpdateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AudioTrack_OnPlaybackPositionUpdateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AudioTrack_OnPlaybackPositionUpdateListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend AudioTrack_OnPlaybackPositionUpdateListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AudioTrack_OnPlaybackPositionUpdateListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AudioTrack_OnPlaybackPositionUpdateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AudioTrack_OnPlaybackPositionUpdateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AudioTrack_OnPlaybackPositionUpdateListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAudioTrack_OnPlaybackPositionUpdateListener {
  fn as_audio_track_on_playback_position_update_listener(Self) -> AudioTrack_OnPlaybackPositionUpdateListener
}

///|
pub impl IsAudioTrack_OnPlaybackPositionUpdateListener for AudioTrack_OnPlaybackPositionUpdateListener with fn as_audio_track_on_playback_position_update_listener(
  self,
) {
  self
}

///|
pub extend AudioTrack_OnPlaybackPositionUpdateListener with IsAudioTrack_OnPlaybackPositionUpdateListener::{
  as_audio_track_on_playback_position_update_listener,
}

///|
pub impl @JavaLang.IsObject for AudioTrack_OnPlaybackPositionUpdateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AudioTrack_OnPlaybackPositionUpdateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_audio_track_on_playback_position_update_listener__on_marker_reached : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$OnPlaybackPositionUpdateListener", b"onMarkerReached",
  b"(Landroid/media/AudioTrack;)V", false,
)

///|
/// Called on the listener to notify it that the previously set marker has been reached by the playback head.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.OnPlaybackPositionUpdateListener#onMarkerReached(android.media.AudioTrack)>
pub fn[T : IsAudioTrack] AudioTrack_OnPlaybackPositionUpdateListener::on_marker_reached(
  self : AudioTrack_OnPlaybackPositionUpdateListener,
  track : T,
) -> Unit {
  m_audio_track_on_playback_position_update_listener__on_marker_reached.invoke_void_obj(
    self.0,
    track.as_audio_track().as_jobject(),
  )
}

///|
let m_audio_track_on_playback_position_update_listener__on_periodic_notification : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/AudioTrack$OnPlaybackPositionUpdateListener", b"onPeriodicNotification",
  b"(Landroid/media/AudioTrack;)V", false,
)

///|
/// Called on the listener to periodically notify it that the playback head has reached a multiple of the notification period.
/// Docs: <https://developer.android.com/reference/android/media/AudioTrack.OnPlaybackPositionUpdateListener#onPeriodicNotification(android.media.AudioTrack)>
pub fn[T : IsAudioTrack] AudioTrack_OnPlaybackPositionUpdateListener::on_periodic_notification(
  self : AudioTrack_OnPlaybackPositionUpdateListener,
  track : T,
) -> Unit {
  m_audio_track_on_playback_position_update_listener__on_periodic_notification.invoke_void_obj(
    self.0,
    track.as_audio_track().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] AudioTrack_OnPlaybackPositionUpdateListener::cast(
  obj : T,
) -> AudioTrack_OnPlaybackPositionUpdateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.AudioTrack$OnPlaybackPositionUpdateListener`.
pub fn AudioTrack_OnPlaybackPositionUpdateListener::implement(
  on_marker_reached? : (AudioTrack?) -> Unit raise?,
  on_periodic_notification? : (AudioTrack?) -> Unit raise?,
) -> AudioTrack_OnPlaybackPositionUpdateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/AudioTrack$OnPlaybackPositionUpdateListener"],
    (__sig, __args) => {
      if __sig == "onMarkerReached(Landroid/media/AudioTrack;)V" &&
        __args.length() >= 1 {
        match on_marker_reached {
          None => None
          Some(__cb) => {
            let __a0 : AudioTrack? = match __args[0] {
              None => None
              Some(obj) => Some(AudioTrack::from_jobject(obj))
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onPeriodicNotification(Landroid/media/AudioTrack;)V" &&
        __args.length() >= 1 {
        match on_periodic_notification {
          None => None
          Some(__cb) => {
            let __a0 : AudioTrack? = match __args[0] {
              None => None
              Some(obj) => Some(AudioTrack::from_jobject(obj))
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
  AudioTrack_OnPlaybackPositionUpdateListener::from_jobject(__proxy)
}
