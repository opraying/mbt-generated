///|
/// Interface definition of a callback to be invoked indicating the completion of a seek operation.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnSeekCompleteListener>
/// java: android.media.MediaPlayer$OnSeekCompleteListener
pub struct MediaPlayer_OnSeekCompleteListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnSeekCompleteListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnSeekCompleteListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnSeekCompleteListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnSeekCompleteListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnSeekCompleteListener")
}

///|
pub impl Eq for MediaPlayer_OnSeekCompleteListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnSeekCompleteListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnSeekCompleteListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnSeekCompleteListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnSeekCompleteListener with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnSeekCompleteListener with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_OnSeekCompleteListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnSeekCompleteListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnSeekCompleteListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnSeekCompleteListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnSeekCompleteListener {
  fn as_media_player_on_seek_complete_listener(Self) -> MediaPlayer_OnSeekCompleteListener
}

///|
pub impl IsMediaPlayer_OnSeekCompleteListener for MediaPlayer_OnSeekCompleteListener with fn as_media_player_on_seek_complete_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnSeekCompleteListener with IsMediaPlayer_OnSeekCompleteListener::{
  as_media_player_on_seek_complete_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnSeekCompleteListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnSeekCompleteListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_player_on_seek_complete_listener__on_seek_complete : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnSeekCompleteListener", b"onSeekComplete", b"(Landroid/media/MediaPlayer;)V",
  false,
)

///|
/// Called to indicate the completion of a seek operation.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnSeekCompleteListener#onSeekComplete(android.media.MediaPlayer)>
pub fn[T : IsMediaPlayer] MediaPlayer_OnSeekCompleteListener::on_seek_complete(
  self : MediaPlayer_OnSeekCompleteListener,
  mp : T,
) -> Unit {
  m_media_player_on_seek_complete_listener__on_seek_complete.invoke_void_obj(
    self.0,
    mp.as_media_player().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnSeekCompleteListener::cast(
  obj : T,
) -> MediaPlayer_OnSeekCompleteListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnSeekCompleteListener.onSeekComplete`.
pub fn MediaPlayer_OnSeekCompleteListener::implement(
  on_seek_complete : (MediaPlayer?) -> Unit raise?,
) -> MediaPlayer_OnSeekCompleteListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnSeekCompleteListener"],
    (__sig, __args) => {
      if __sig == "onSeekComplete(Landroid/media/MediaPlayer;)V" &&
        __args.length() >= 1 {
        let __a0 : MediaPlayer? = match __args[0] {
          None => None
          Some(obj) => Some(MediaPlayer::from_jobject(obj))
        }
        on_seek_complete(__a0)
        None
      } else {
        None
      }
    },
  )
  MediaPlayer_OnSeekCompleteListener::from_jobject(__proxy)
}
