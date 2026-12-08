///|
/// Interface definition of a callback to be invoked to communicate some info and/or warning about the media or its playback.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnInfoListener>
/// java: android.media.MediaPlayer$OnInfoListener
pub struct MediaPlayer_OnInfoListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnInfoListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnInfoListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnInfoListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnInfoListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnInfoListener")
}

///|
pub impl Eq for MediaPlayer_OnInfoListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnInfoListener with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnInfoListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnInfoListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnInfoListener with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnInfoListener with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_OnInfoListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnInfoListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnInfoListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnInfoListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnInfoListener {
  fn as_media_player_on_info_listener(Self) -> MediaPlayer_OnInfoListener
}

///|
pub impl IsMediaPlayer_OnInfoListener for MediaPlayer_OnInfoListener with fn as_media_player_on_info_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnInfoListener with IsMediaPlayer_OnInfoListener::{
  as_media_player_on_info_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnInfoListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnInfoListener with @JavaLang.IsObject::{as_object}

///|
let m_media_player_on_info_listener__on_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnInfoListener", b"onInfo", b"(Landroid/media/MediaPlayer;II)Z",
  false,
)

///|
/// Called to indicate an info or a warning.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnInfoListener#onInfo(android.media.MediaPlayer,%20int,%20int)>
pub fn[T : IsMediaPlayer] MediaPlayer_OnInfoListener::on_info(
  self : MediaPlayer_OnInfoListener,
  mp : T,
  what : Int32,
  extra : Int32,
) -> Bool {
  let args = m_media_player_on_info_listener__on_info.borrow_args(3)
  let held0 = mp.as_media_player().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, what)
  args.set_i32(2, extra)
  let value = m_media_player_on_info_listener__on_info.invoke_bool(self.0, args)
  m_media_player_on_info_listener__on_info.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnInfoListener::cast(
  obj : T,
) -> MediaPlayer_OnInfoListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnInfoListener.onInfo`.
pub fn MediaPlayer_OnInfoListener::implement(
  on_info : (MediaPlayer?, Int32, Int32) -> Bool raise?,
) -> MediaPlayer_OnInfoListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnInfoListener"],
    (__sig, __args) => {
      if __sig == "onInfo(Landroid/media/MediaPlayer;II)Z" &&
        __args.length() >= 3 {
        let __a0 : MediaPlayer? = match __args[0] {
          None => None
          Some(obj) => Some(MediaPlayer::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        Some(@JniRuntime.box_bool(on_info(__a0, __a1, __a2)))
      } else {
        None
      }
    },
  )
  MediaPlayer_OnInfoListener::from_jobject(__proxy)
}
