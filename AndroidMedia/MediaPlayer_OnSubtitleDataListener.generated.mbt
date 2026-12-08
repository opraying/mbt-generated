///|
/// Interface definition of a callback to be invoked when a player subtitle track has new subtitle data available.
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnSubtitleDataListener>
/// java: android.media.MediaPlayer$OnSubtitleDataListener
pub struct MediaPlayer_OnSubtitleDataListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnSubtitleDataListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnSubtitleDataListener with fn from_jobject(
  obj,
) {
  MediaPlayer_OnSubtitleDataListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaPlayer_OnSubtitleDataListener with fn static_class_name() {
  Some(b"android/media/MediaPlayer$OnSubtitleDataListener")
}

///|
pub impl Eq for MediaPlayer_OnSubtitleDataListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaPlayer_OnSubtitleDataListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaPlayer_OnSubtitleDataListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaPlayer_OnSubtitleDataListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaPlayer_OnSubtitleDataListener with Eq::{equal, not_equal}

///|
pub extend MediaPlayer_OnSubtitleDataListener with Hash::{hash_combine, hash}

///|
pub extend MediaPlayer_OnSubtitleDataListener with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaPlayer_OnSubtitleDataListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaPlayer_OnSubtitleDataListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaPlayer_OnSubtitleDataListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaPlayer_OnSubtitleDataListener {
  fn as_media_player_on_subtitle_data_listener(Self) -> MediaPlayer_OnSubtitleDataListener
}

///|
pub impl IsMediaPlayer_OnSubtitleDataListener for MediaPlayer_OnSubtitleDataListener with fn as_media_player_on_subtitle_data_listener(
  self,
) {
  self
}

///|
pub extend MediaPlayer_OnSubtitleDataListener with IsMediaPlayer_OnSubtitleDataListener::{
  as_media_player_on_subtitle_data_listener,
}

///|
pub impl @JavaLang.IsObject for MediaPlayer_OnSubtitleDataListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaPlayer_OnSubtitleDataListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_player_on_subtitle_data_listener__on_subtitle_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaPlayer$OnSubtitleDataListener", b"onSubtitleData", b"(Landroid/media/MediaPlayer;Landroid/media/SubtitleData;)V",
  false,
)

///|
/// Method called when new subtitle data is available
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaPlayer.OnSubtitleDataListener#onSubtitleData(android.media.MediaPlayer,%20android.media.SubtitleData)>
pub fn[T0 : IsMediaPlayer, T1 : IsSubtitleData] MediaPlayer_OnSubtitleDataListener::on_subtitle_data(
  self : MediaPlayer_OnSubtitleDataListener,
  mp : T0,
  data : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  m_media_player_on_subtitle_data_listener__on_subtitle_data.invoke_void_obj_obj(
    self.0,
    mp.as_media_player().as_jobject(),
    data.as_subtitle_data().as_jobject(),
  )
}

///|
pub fn MediaPlayer_OnSubtitleDataListener::on_subtitle_data_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaPlayer_OnSubtitleDataListener::cast(
  obj : T,
) -> MediaPlayer_OnSubtitleDataListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.media.MediaPlayer$OnSubtitleDataListener.onSubtitleData`.
pub fn MediaPlayer_OnSubtitleDataListener::implement(
  on_subtitle_data : (MediaPlayer, SubtitleData) -> Unit raise?,
) -> MediaPlayer_OnSubtitleDataListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/media/MediaPlayer$OnSubtitleDataListener"],
    (__sig, __args) => {
      if __sig ==
        "onSubtitleData(Landroid/media/MediaPlayer;Landroid/media/SubtitleData;)V" &&
        __args.length() >= 2 {
        let __a0 : MediaPlayer = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            MediaPlayer::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => MediaPlayer::from_jobject(obj)
        }
        let __a1 : SubtitleData = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            SubtitleData::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => SubtitleData::from_jobject(obj)
        }
        on_subtitle_data(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  MediaPlayer_OnSubtitleDataListener::from_jobject(__proxy)
}
