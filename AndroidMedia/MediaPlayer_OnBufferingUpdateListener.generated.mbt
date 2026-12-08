///|
/// Interface definition of a callback to be invoked indicating buffering status of a media resource being streamed over the network.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnBufferingUpdateListener>
/// java: android.media.MediaPlayer$OnBufferingUpdateListener
pub struct MediaPlayer_OnBufferingUpdateListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnBufferingUpdateListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnBufferingUpdateListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnBufferingUpdateListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnBufferingUpdateListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnBufferingUpdateListener")
}

///|
pub impl Eq for MediaPlayer_OnBufferingUpdateListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnBufferingUpdateListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnBufferingUpdateListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnBufferingUpdateListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnBufferingUpdateListener with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnBufferingUpdateListener with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_OnBufferingUpdateListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnBufferingUpdateListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnBufferingUpdateListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnBufferingUpdateListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnBufferingUpdateListener {
  fn as_media_player_on_buffering_update_listener(Self) -> MediaPlayer_OnBufferingUpdateListener
}

///|
pub impl IsMediaPlayer_OnBufferingUpdateListener for MediaPlayer_OnBufferingUpdateListener with fn as_media_player_on_buffering_update_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnBufferingUpdateListener with IsMediaPlayer_OnBufferingUpdateListener::{
  as_media_player_on_buffering_update_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnBufferingUpdateListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnBufferingUpdateListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_player_on_buffering_update_listener__on_buffering_update : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnBufferingUpdateListener", b"onBufferingUpdate", b"(Landroid/media/MediaPlayer;I)V",
  false,
)

///|
/// Called to update status in buffering a media stream received through progressive HTTP download.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnBufferingUpdateListener#onBufferingUpdate(android.media.MediaPlayer,%20int)>
pub fn[T : IsMediaPlayer] MediaPlayer_OnBufferingUpdateListener::on_buffering_update(
  self : MediaPlayer_OnBufferingUpdateListener,
  mp : T,
  percent : Int32,
) -> Unit {
  m_media_player_on_buffering_update_listener__on_buffering_update.invoke_void_obj_i32(
    self.0,
    mp.as_media_player().as_jobject(),
    percent,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnBufferingUpdateListener::cast(
  obj : T,
) -> MediaPlayer_OnBufferingUpdateListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnBufferingUpdateListener.onBufferingUpdate`.
pub fn MediaPlayer_OnBufferingUpdateListener::implement(
  on_buffering_update : (MediaPlayer?, Int32) -> Unit raise?,
) -> MediaPlayer_OnBufferingUpdateListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnBufferingUpdateListener"],
    (__sig, __args) => {
      if __sig == "onBufferingUpdate(Landroid/media/MediaPlayer;I)V" &&
        __args.length() >= 2 {
        let __a0 : MediaPlayer? = match __args[0] {
          None => None
          Some(obj) => Some(MediaPlayer::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_buffering_update(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  MediaPlayer_OnBufferingUpdateListener::from_jobject(__proxy)
}
