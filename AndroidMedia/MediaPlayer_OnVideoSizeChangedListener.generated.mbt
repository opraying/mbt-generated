///|
/// Interface definition of a callback to be invoked when the video size is first known or updated
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnVideoSizeChangedListener>
/// java: android.media.MediaPlayer$OnVideoSizeChangedListener
pub struct MediaPlayer_OnVideoSizeChangedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnVideoSizeChangedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnVideoSizeChangedListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnVideoSizeChangedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnVideoSizeChangedListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnVideoSizeChangedListener")
}

///|
pub impl Eq for MediaPlayer_OnVideoSizeChangedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnVideoSizeChangedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnVideoSizeChangedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnVideoSizeChangedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnVideoSizeChangedListener with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnVideoSizeChangedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaPlayer_OnVideoSizeChangedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnVideoSizeChangedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnVideoSizeChangedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnVideoSizeChangedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnVideoSizeChangedListener {
  fn as_media_player_on_video_size_changed_listener(Self) -> MediaPlayer_OnVideoSizeChangedListener
}

///|
pub impl IsMediaPlayer_OnVideoSizeChangedListener for MediaPlayer_OnVideoSizeChangedListener with fn as_media_player_on_video_size_changed_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnVideoSizeChangedListener with IsMediaPlayer_OnVideoSizeChangedListener::{
  as_media_player_on_video_size_changed_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnVideoSizeChangedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnVideoSizeChangedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_player_on_video_size_changed_listener__on_video_size_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnVideoSizeChangedListener", b"onVideoSizeChanged",
  b"(Landroid/media/MediaPlayer;II)V", false,
)

///|
/// Called to indicate the video size The video size (width and height) could be 0 if there was no video, no display surface was set, or the value was not determined yet.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnVideoSizeChangedListener#onVideoSizeChanged(android.media.MediaPlayer,%20int,%20int)>
pub fn[T : IsMediaPlayer] MediaPlayer_OnVideoSizeChangedListener::on_video_size_changed(
  self : MediaPlayer_OnVideoSizeChangedListener,
  mp : T,
  width : Int32,
  height : Int32,
) -> Unit {
  m_media_player_on_video_size_changed_listener__on_video_size_changed.invoke_void_obj_i32_i32(
    self.0,
    mp.as_media_player().as_jobject(),
    width,
    height,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnVideoSizeChangedListener::cast(
  obj : T,
) -> MediaPlayer_OnVideoSizeChangedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnVideoSizeChangedListener.onVideoSizeChanged`.
pub fn MediaPlayer_OnVideoSizeChangedListener::implement(
  on_video_size_changed : (MediaPlayer?, Int32, Int32) -> Unit raise?,
) -> MediaPlayer_OnVideoSizeChangedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnVideoSizeChangedListener"],
    (__sig, __args) => {
      if __sig == "onVideoSizeChanged(Landroid/media/MediaPlayer;II)V" &&
        __args.length() >= 3 {
        let __a0 : MediaPlayer? = match __args[0] {
          None => None
          Some(obj) => Some(MediaPlayer::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        let __a2 = @JniRuntime.unbox_int(__args[2])
        on_video_size_changed(__a0, __a1, __a2)
        None
      } else {
        None
      }
    },
  )
  MediaPlayer_OnVideoSizeChangedListener::from_jobject(__proxy)
}
