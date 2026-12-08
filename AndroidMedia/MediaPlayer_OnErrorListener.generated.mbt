///|
/// Interface definition of a callback to be invoked when there has been an error during an asynchronous operation (other errors will throw exceptions at method call time).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnErrorListener>
/// java: android.media.MediaPlayer$OnErrorListener
pub struct MediaPlayer_OnErrorListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnErrorListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnErrorListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnErrorListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnErrorListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnErrorListener")
}

///|
pub impl Eq for MediaPlayer_OnErrorListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnErrorListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnErrorListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnErrorListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnErrorListener with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnErrorListener with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_OnErrorListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnErrorListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnErrorListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnErrorListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnErrorListener {
  fn as_media_player_on_error_listener(Self) -> MediaPlayer_OnErrorListener
}

///|
pub impl IsMediaPlayer_OnErrorListener for MediaPlayer_OnErrorListener with fn as_media_player_on_error_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnErrorListener with IsMediaPlayer_OnErrorListener::{
  as_media_player_on_error_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnErrorListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnErrorListener with @JavaLang.IsObject::{as_object}

///|
let m_media_player_on_error_listener__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnErrorListener", b"onError", b"(Landroid/media/MediaPlayer;II)Z",
  false,
)

///|
/// Called to indicate an error.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnErrorListener#onError(android.media.MediaPlayer,%20int,%20int)>
pub fn[T : IsMediaPlayer] MediaPlayer_OnErrorListener::on_error(
  self : MediaPlayer_OnErrorListener,
  mp : T,
  what : Int32,
  extra : Int32,
) -> Bool {
  let args = m_media_player_on_error_listener__on_error.borrow_args(3)
  let held0 = mp.as_media_player().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, what)
  args.set_i32(2, extra)
  let value = m_media_player_on_error_listener__on_error.invoke_bool(
    self.0,
    args,
  )
  m_media_player_on_error_listener__on_error.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnErrorListener::cast(
  obj : T,
) -> MediaPlayer_OnErrorListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnErrorListener.onError`.
pub fn MediaPlayer_OnErrorListener::implement(
  on_error : (MediaPlayer?, Int32, Int32) -> Bool raise?,
) -> MediaPlayer_OnErrorListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnErrorListener"],
    (__sig, __args) => {
      if __sig == "onError(Landroid/media/MediaPlayer;II)Z" &&
        __args.length() >= 3 {
        let __a0 : MediaPlayer? = match __args[0] {
          None => None
          Some(obj) => Some(MediaPlayer::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        Some(@JniRuntime.box_bool(on_error(__a0, __a1, __a2)))
      } else {
        None
      }
    },
  )
  MediaPlayer_OnErrorListener::from_jobject(__proxy)
}
