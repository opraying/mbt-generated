///|
/// Interface definition of a callback to be invoked when the app can do DRM configuration (get/set properties) before the session is opened.
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnDrmConfigHelper>
/// java: android.media.MediaPlayer$OnDrmConfigHelper
pub struct MediaPlayer_OnDrmConfigHelper(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnDrmConfigHelper with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnDrmConfigHelper with fn from_jobject(
  obj,
) {
  MediaPlayer_OnDrmConfigHelper(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnDrmConfigHelper with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnDrmConfigHelper")
}

///|
pub impl Eq for MediaPlayer_OnDrmConfigHelper with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnDrmConfigHelper with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnDrmConfigHelper with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnDrmConfigHelper with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnDrmConfigHelper with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnDrmConfigHelper with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_OnDrmConfigHelper with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnDrmConfigHelper with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnDrmConfigHelper",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnDrmConfigHelper with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnDrmConfigHelper {
  fn as_media_player_on_drm_config_helper(Self) -> MediaPlayer_OnDrmConfigHelper
}

///|
pub impl IsMediaPlayer_OnDrmConfigHelper for MediaPlayer_OnDrmConfigHelper with fn as_media_player_on_drm_config_helper(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnDrmConfigHelper with IsMediaPlayer_OnDrmConfigHelper::{
  as_media_player_on_drm_config_helper,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnDrmConfigHelper with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnDrmConfigHelper with @JavaLang.IsObject::{as_object}

///|
let m_media_player_on_drm_config_helper__on_drm_config : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnDrmConfigHelper", b"onDrmConfig", b"(Landroid/media/MediaPlayer;)V",
  false,
)

///|
/// Called to give the app the opportunity to configure DRM before the session is created
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnDrmConfigHelper#onDrmConfig(android.media.MediaPlayer)>
pub fn[T : IsMediaPlayer] MediaPlayer_OnDrmConfigHelper::on_drm_config(
  self : MediaPlayer_OnDrmConfigHelper,
  mp : T,
) -> Unit {
  m_media_player_on_drm_config_helper__on_drm_config.invoke_void_obj(
    self.0,
    mp.as_media_player().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnDrmConfigHelper::cast(
  obj : T,
) -> MediaPlayer_OnDrmConfigHelper? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnDrmConfigHelper.onDrmConfig`.
pub fn MediaPlayer_OnDrmConfigHelper::implement(
  on_drm_config : (MediaPlayer?) -> Unit raise?,
) -> MediaPlayer_OnDrmConfigHelper raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnDrmConfigHelper"],
    (__sig, __args) => {
      if __sig == "onDrmConfig(Landroid/media/MediaPlayer;)V" &&
        __args.length() >= 1 {
        let __a0 : MediaPlayer? = match __args[0] {
          None => None
          Some(obj) => Some(MediaPlayer::from_jobject(obj))
        }
        on_drm_config(__a0)
        None
      } else {
        None
      }
    },
  )
  MediaPlayer_OnDrmConfigHelper::from_jobject(__proxy)
}
