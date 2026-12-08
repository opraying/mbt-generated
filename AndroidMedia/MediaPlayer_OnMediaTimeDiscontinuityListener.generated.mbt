///|
/// Interface definition of a callback to be invoked when discontinuity in the normal progression of the media time is detected.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnMediaTimeDiscontinuityListener>
/// java: android.media.MediaPlayer$OnMediaTimeDiscontinuityListener
pub struct MediaPlayer_OnMediaTimeDiscontinuityListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnMediaTimeDiscontinuityListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnMediaTimeDiscontinuityListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnMediaTimeDiscontinuityListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnMediaTimeDiscontinuityListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnMediaTimeDiscontinuityListener")
}

///|
pub impl Eq for MediaPlayer_OnMediaTimeDiscontinuityListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnMediaTimeDiscontinuityListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnMediaTimeDiscontinuityListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnMediaTimeDiscontinuityListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnMediaTimeDiscontinuityListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend MediaPlayer_OnMediaTimeDiscontinuityListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend MediaPlayer_OnMediaTimeDiscontinuityListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for MediaPlayer_OnMediaTimeDiscontinuityListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnMediaTimeDiscontinuityListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnMediaTimeDiscontinuityListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsMediaPlayer_OnMediaTimeDiscontinuityListener {
  fn as_media_player_on_media_time_discontinuity_listener(Self) -> MediaPlayer_OnMediaTimeDiscontinuityListener
}

///|
pub impl IsMediaPlayer_OnMediaTimeDiscontinuityListener for MediaPlayer_OnMediaTimeDiscontinuityListener with fn as_media_player_on_media_time_discontinuity_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnMediaTimeDiscontinuityListener with IsMediaPlayer_OnMediaTimeDiscontinuityListener::{
  as_media_player_on_media_time_discontinuity_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnMediaTimeDiscontinuityListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnMediaTimeDiscontinuityListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_player_on_media_time_discontinuity_listener__on_media_time_discontinuity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnMediaTimeDiscontinuityListener", b"onMediaTimeDiscontinuity",
  b"(Landroid/media/MediaPlayer;Landroid/media/MediaTimestamp;)V", false,
)

///|
/// Called to indicate a time discontinuity has occured.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnMediaTimeDiscontinuityListener#onMediaTimeDiscontinuity(android.media.MediaPlayer,%20android.media.MediaTimestamp)>
pub fn[T0 : IsMediaPlayer, T1 : IsMediaTimestamp] MediaPlayer_OnMediaTimeDiscontinuityListener::on_media_time_discontinuity(
  self : MediaPlayer_OnMediaTimeDiscontinuityListener,
  mp : T0,
  mts : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_player_on_media_time_discontinuity_listener__on_media_time_discontinuity.invoke_void_obj_obj(
    self.0,
    mp.as_media_player().as_jobject(),
    mts.as_media_timestamp().as_jobject(),
  )
}

///|
pub fn MediaPlayer_OnMediaTimeDiscontinuityListener::on_media_time_discontinuity_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnMediaTimeDiscontinuityListener::cast(
  obj : T,
) -> MediaPlayer_OnMediaTimeDiscontinuityListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnMediaTimeDiscontinuityListener.onMediaTimeDiscontinuity`.
pub fn MediaPlayer_OnMediaTimeDiscontinuityListener::implement(
  on_media_time_discontinuity : (MediaPlayer, MediaTimestamp) -> Unit raise?,
) -> MediaPlayer_OnMediaTimeDiscontinuityListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnMediaTimeDiscontinuityListener"],
    (__sig, __args) => {
      if __sig ==
        "onMediaTimeDiscontinuity(Landroid/media/MediaPlayer;Landroid/media/MediaTimestamp;)V" &&
        __args.length() >= 2 {
        let __a0 : MediaPlayer = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MediaPlayer::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaPlayer::from_jobject(obj)
        }
        let __a1 : MediaTimestamp = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            MediaTimestamp::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaTimestamp::from_jobject(obj)
        }
        on_media_time_discontinuity(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  MediaPlayer_OnMediaTimeDiscontinuityListener::from_jobject(__proxy)
}
