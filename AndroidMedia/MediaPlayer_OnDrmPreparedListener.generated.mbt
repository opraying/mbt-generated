///|
/// Interface definition of a callback to notify the app when the DRM is ready for key request/response
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnDrmPreparedListener>
/// java: android.media.MediaPlayer$OnDrmPreparedListener
pub struct MediaPlayer_OnDrmPreparedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnDrmPreparedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnDrmPreparedListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnDrmPreparedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnDrmPreparedListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnDrmPreparedListener")
}

///|
pub impl Eq for MediaPlayer_OnDrmPreparedListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnDrmPreparedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnDrmPreparedListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnDrmPreparedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnDrmPreparedListener with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnDrmPreparedListener with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_OnDrmPreparedListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnDrmPreparedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnDrmPreparedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnDrmPreparedListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnDrmPreparedListener {
  fn as_media_player_on_drm_prepared_listener(Self) -> MediaPlayer_OnDrmPreparedListener
}

///|
pub impl IsMediaPlayer_OnDrmPreparedListener for MediaPlayer_OnDrmPreparedListener with fn as_media_player_on_drm_prepared_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnDrmPreparedListener with IsMediaPlayer_OnDrmPreparedListener::{
  as_media_player_on_drm_prepared_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnDrmPreparedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnDrmPreparedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_player_on_drm_prepared_listener__on_drm_prepared : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnDrmPreparedListener", b"onDrmPrepared", b"(Landroid/media/MediaPlayer;I)V",
  false,
)

///|
/// Called to notify the app that prepareDrm is finished and ready for key request/response
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnDrmPreparedListener#onDrmPrepared(android.media.MediaPlayer,%20int)>
pub fn[T : IsMediaPlayer] MediaPlayer_OnDrmPreparedListener::on_drm_prepared(
  self : MediaPlayer_OnDrmPreparedListener,
  mp : T,
  status : Int32,
) -> Unit {
  m_media_player_on_drm_prepared_listener__on_drm_prepared.invoke_void_obj_i32(
    self.0,
    mp.as_media_player().as_jobject(),
    status,
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnDrmPreparedListener::cast(
  obj : T,
) -> MediaPlayer_OnDrmPreparedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnDrmPreparedListener.onDrmPrepared`.
pub fn MediaPlayer_OnDrmPreparedListener::implement(
  on_drm_prepared : (MediaPlayer?, Int32) -> Unit raise?,
) -> MediaPlayer_OnDrmPreparedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnDrmPreparedListener"],
    (__sig, __args) => {
      if __sig == "onDrmPrepared(Landroid/media/MediaPlayer;I)V" &&
        __args.length() >= 2 {
        let __a0 : MediaPlayer? = match __args[0] {
          None => None
          Some(obj) => Some(MediaPlayer::from_jobject(obj))
        }
        let __a1 = @JniRuntime.unbox_int(__args[1])
        on_drm_prepared(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  MediaPlayer_OnDrmPreparedListener::from_jobject(__proxy)
}
