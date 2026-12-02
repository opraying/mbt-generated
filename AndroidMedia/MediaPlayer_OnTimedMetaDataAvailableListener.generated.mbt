/// Interface definition of a callback to be invoked when a track has timed metadata available.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnTimedMetaDataAvailableListener>
/// java: android.media.MediaPlayer$OnTimedMetaDataAvailableListener
pub struct MediaPlayer_OnTimedMetaDataAvailableListener(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaPlayer_OnTimedMetaDataAvailableListener with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaPlayer_OnTimedMetaDataAvailableListener with from_jobject(obj) {
  MediaPlayer_OnTimedMetaDataAvailableListener(obj)
}

pub impl @JniRuntime.JavaObject for MediaPlayer_OnTimedMetaDataAvailableListener with static_class_name() {
  Some(b"android/media/MediaPlayer$OnTimedMetaDataAvailableListener")
}

pub impl Eq for MediaPlayer_OnTimedMetaDataAvailableListener with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaPlayer_OnTimedMetaDataAvailableListener with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaPlayer_OnTimedMetaDataAvailableListener with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaPlayer_OnTimedMetaDataAvailableListener with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaPlayer_OnTimedMetaDataAvailableListener with Eq::{equal, not_equal}

pub extend MediaPlayer_OnTimedMetaDataAvailableListener with Hash::{hash_combine, hash}

pub extend MediaPlayer_OnTimedMetaDataAvailableListener with Show::{output, to_string}

pub impl @debug.Debug for MediaPlayer_OnTimedMetaDataAvailableListener with to_repr(self) {
  @debug.Repr::opaque_("MediaPlayer_OnTimedMetaDataAvailableListener", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaPlayer_OnTimedMetaDataAvailableListener with @debug.Debug::{to_repr}

pub(open) trait IsMediaPlayer_OnTimedMetaDataAvailableListener {
  as_media_player_on_timed_meta_data_available_listener(Self) -> MediaPlayer_OnTimedMetaDataAvailableListener
}

pub impl IsMediaPlayer_OnTimedMetaDataAvailableListener for MediaPlayer_OnTimedMetaDataAvailableListener with as_media_player_on_timed_meta_data_available_listener(self) {
  self
}

pub extend MediaPlayer_OnTimedMetaDataAvailableListener with IsMediaPlayer_OnTimedMetaDataAvailableListener::{as_media_player_on_timed_meta_data_available_listener}

pub impl @JavaLang.IsObject for MediaPlayer_OnTimedMetaDataAvailableListener with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaPlayer_OnTimedMetaDataAvailableListener with @JavaLang.IsObject::{as_object}

let m_media_player_on_timed_meta_data_available_listener__on_timed_meta_data_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaPlayer$OnTimedMetaDataAvailableListener", b"onTimedMetaDataAvailable", b"(Landroid/media/MediaPlayer;Landroid/media/TimedMetaData;)V", false)
/// Called to indicate avaliable timed metadata
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnTimedMetaDataAvailableListener#onTimedMetaDataAvailable(android.media.MediaPlayer,%20android.media.TimedMetaData)>
pub fn[T0 : IsMediaPlayer, T1 : IsTimedMetaData] MediaPlayer_OnTimedMetaDataAvailableListener::on_timed_meta_data_available(self : MediaPlayer_OnTimedMetaDataAvailableListener, mp : T0, data : T1) -> Unit {
  let args = m_media_player_on_timed_meta_data_available_listener__on_timed_meta_data_available.borrow_args(2)
  let held0 = mp.as_media_player().as_jobject()
  args.set_obj(0, held0)
  let held1 = data.as_timed_meta_data().as_jobject()
  args.set_obj(1, held1)
  m_media_player_on_timed_meta_data_available_listener__on_timed_meta_data_available.invoke_void(self.0, args)
  m_media_player_on_timed_meta_data_available_listener__on_timed_meta_data_available.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnTimedMetaDataAvailableListener::cast(obj : T) -> MediaPlayer_OnTimedMetaDataAvailableListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnTimedMetaDataAvailableListener.onTimedMetaDataAvailable`.
pub fn MediaPlayer_OnTimedMetaDataAvailableListener::implement(on_timed_meta_data_available : (MediaPlayer?, TimedMetaData?) -> Unit raise?) -> MediaPlayer_OnTimedMetaDataAvailableListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/media/MediaPlayer$OnTimedMetaDataAvailableListener"], (__sig, __args) => {
    if __sig == "onTimedMetaDataAvailable(Landroid/media/MediaPlayer;Landroid/media/TimedMetaData;)V" && __args.length() >= 2 {
      let __a0 : MediaPlayer? = match __args[0] {
        None => None
        Some(obj) => Some(MediaPlayer::from_jobject(obj))
      }
      let __a1 : TimedMetaData? = match __args[1] {
        None => None
        Some(obj) => Some(TimedMetaData::from_jobject(obj))
      }
      on_timed_meta_data_available(__a0, __a1)
      None
    } else {
      None
    }
  })
  MediaPlayer_OnTimedMetaDataAvailableListener::from_jobject(__proxy)
}

