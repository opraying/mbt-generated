///|
/// Interface definition for a callback to be invoked when the media source is ready for playback.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnPreparedListener>
/// java: android.media.MediaPlayer$OnPreparedListener
pub struct MediaPlayer_OnPreparedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnPreparedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnPreparedListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnPreparedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnPreparedListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnPreparedListener")
}

///|
pub impl Eq for MediaPlayer_OnPreparedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnPreparedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnPreparedListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnPreparedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnPreparedListener with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnPreparedListener with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_OnPreparedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnPreparedListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnPreparedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnPreparedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnPreparedListener {
  fn as_media_player_on_prepared_listener(Self) -> MediaPlayer_OnPreparedListener
}

///|
pub impl IsMediaPlayer_OnPreparedListener for MediaPlayer_OnPreparedListener with fn as_media_player_on_prepared_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnPreparedListener with IsMediaPlayer_OnPreparedListener::{
  as_media_player_on_prepared_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnPreparedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnPreparedListener with @JavaLang.IsObject::{as_object}

///|
let m_media_player_on_prepared_listener__on_prepared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnPreparedListener", b"onPrepared", b"(Landroid/media/MediaPlayer;)V",
  false,
)

///|
/// Called when the media file is ready for playback.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnPreparedListener#onPrepared(android.media.MediaPlayer)>
pub fn[T : IsMediaPlayer] MediaPlayer_OnPreparedListener::on_prepared(
  self : MediaPlayer_OnPreparedListener,
  mp : T,
) -> Unit {
  m_media_player_on_prepared_listener__on_prepared.invoke_void_obj(
    self.0,
    mp.as_media_player().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnPreparedListener::cast(
  obj : T,
) -> MediaPlayer_OnPreparedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnPreparedListener.onPrepared`.
pub fn MediaPlayer_OnPreparedListener::implement(
  on_prepared : (MediaPlayer?) -> Unit raise?,
) -> MediaPlayer_OnPreparedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnPreparedListener"],
    (__sig, __args) => {
      if __sig == "onPrepared(Landroid/media/MediaPlayer;)V" &&
        __args.length() >= 1 {
        let __a0 : MediaPlayer? = match __args[0] {
          None => None
          Some(obj) => Some(MediaPlayer::from_jobject(obj))
        }
        on_prepared(__a0)
        None
      } else {
        None
      }
    },
  )
  MediaPlayer_OnPreparedListener::from_jobject(__proxy)
}
