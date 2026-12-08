///|
/// Interface definition of a callback to be invoked when the DRM info becomes available
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnDrmInfoListener>
/// java: android.media.MediaPlayer$OnDrmInfoListener
pub struct MediaPlayer_OnDrmInfoListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnDrmInfoListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnDrmInfoListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnDrmInfoListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnDrmInfoListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnDrmInfoListener")
}

///|
pub impl Eq for MediaPlayer_OnDrmInfoListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnDrmInfoListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnDrmInfoListener with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnDrmInfoListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnDrmInfoListener with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnDrmInfoListener with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_OnDrmInfoListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnDrmInfoListener with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnDrmInfoListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnDrmInfoListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnDrmInfoListener {
  fn as_media_player_on_drm_info_listener(Self) -> MediaPlayer_OnDrmInfoListener
}

///|
pub impl IsMediaPlayer_OnDrmInfoListener for MediaPlayer_OnDrmInfoListener with fn as_media_player_on_drm_info_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnDrmInfoListener with IsMediaPlayer_OnDrmInfoListener::{
  as_media_player_on_drm_info_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnDrmInfoListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnDrmInfoListener with @JavaLang.IsObject::{as_object}

///|
let m_media_player_on_drm_info_listener__on_drm_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnDrmInfoListener", b"onDrmInfo", b"(Landroid/media/MediaPlayer;Landroid/media/MediaPlayer$DrmInfo;)V",
  false,
)

///|
/// Called to indicate DRM info is available
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnDrmInfoListener#onDrmInfo(android.media.MediaPlayer,%20android.media.MediaPlayer.DrmInfo)>
pub fn[T0 : IsMediaPlayer, T1 : IsMediaPlayer_DrmInfo] MediaPlayer_OnDrmInfoListener::on_drm_info(
  self : MediaPlayer_OnDrmInfoListener,
  mp : T0,
  drm_info : T1,
) -> Unit {
  m_media_player_on_drm_info_listener__on_drm_info.invoke_void_obj_obj(
    self.0,
    mp.as_media_player().as_jobject(),
    drm_info.as_media_player_drm_info().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnDrmInfoListener::cast(
  obj : T,
) -> MediaPlayer_OnDrmInfoListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnDrmInfoListener.onDrmInfo`.
pub fn MediaPlayer_OnDrmInfoListener::implement(
  on_drm_info : (MediaPlayer?, MediaPlayer_DrmInfo?) -> Unit raise?,
) -> MediaPlayer_OnDrmInfoListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnDrmInfoListener"],
    (__sig, __args) => {
      if __sig ==
        "onDrmInfo(Landroid/media/MediaPlayer;Landroid/media/MediaPlayer$DrmInfo;)V" &&
        __args.length() >= 2 {
        let __a0 : MediaPlayer? = match __args[0] {
          None => None
          Some(obj) => Some(MediaPlayer::from_jobject(obj))
        }
        let __a1 : MediaPlayer_DrmInfo? = match __args[1] {
          None => None
          Some(obj) => Some(MediaPlayer_DrmInfo::from_jobject(obj))
        }
        on_drm_info(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  MediaPlayer_OnDrmInfoListener::from_jobject(__proxy)
}
