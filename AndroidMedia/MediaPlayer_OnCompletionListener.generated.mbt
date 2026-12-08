///|
/// Interface definition for a callback to be invoked when playback of a media source has completed.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnCompletionListener>
/// java: android.media.MediaPlayer$OnCompletionListener
pub struct MediaPlayer_OnCompletionListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnCompletionListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnCompletionListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnCompletionListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnCompletionListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnCompletionListener")
}

///|
pub impl Eq for MediaPlayer_OnCompletionListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnCompletionListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnCompletionListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnCompletionListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnCompletionListener with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnCompletionListener with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_OnCompletionListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnCompletionListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnCompletionListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnCompletionListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnCompletionListener {
  fn as_media_player_on_completion_listener(Self) -> MediaPlayer_OnCompletionListener
}

///|
pub impl IsMediaPlayer_OnCompletionListener for MediaPlayer_OnCompletionListener with fn as_media_player_on_completion_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnCompletionListener with IsMediaPlayer_OnCompletionListener::{
  as_media_player_on_completion_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnCompletionListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnCompletionListener with @JavaLang.IsObject::{as_object}

///|
let m_media_player_on_completion_listener__on_completion : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnCompletionListener", b"onCompletion", b"(Landroid/media/MediaPlayer;)V",
  false,
)

///|
/// Called when the end of a media source is reached during playback.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnCompletionListener#onCompletion(android.media.MediaPlayer)>
pub fn[T : IsMediaPlayer] MediaPlayer_OnCompletionListener::on_completion(
  self : MediaPlayer_OnCompletionListener,
  mp : T,
) -> Unit {
  m_media_player_on_completion_listener__on_completion.invoke_void_obj(
    self.0,
    mp.as_media_player().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnCompletionListener::cast(
  obj : T,
) -> MediaPlayer_OnCompletionListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnCompletionListener.onCompletion`.
pub fn MediaPlayer_OnCompletionListener::implement(
  on_completion : (MediaPlayer?) -> Unit raise?,
) -> MediaPlayer_OnCompletionListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnCompletionListener"],
    (__sig, __args) => {
      if __sig == "onCompletion(Landroid/media/MediaPlayer;)V" &&
        __args.length() >= 1 {
        let __a0 : MediaPlayer? = match __args[0] {
          None => None
          Some(obj) => Some(MediaPlayer::from_jobject(obj))
        }
        on_completion(__a0)
        None
      } else {
        None
      }
    },
  )
  MediaPlayer_OnCompletionListener::from_jobject(__proxy)
}
