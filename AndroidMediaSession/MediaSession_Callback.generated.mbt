///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback>
/// java: android.media.session.MediaSession$Callback
pub struct MediaSession_Callback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSession_Callback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSession_Callback with fn from_jobject(
  obj,
) {
  MediaSession_Callback(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSession_Callback with fn static_class_name() {
  Some(b"android/media/session/MediaSession$Callback")
}

///|
pub impl Eq for MediaSession_Callback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSession_Callback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSession_Callback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSession_Callback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSession_Callback with Eq::{equal, not_equal}

///|
pub extend MediaSession_Callback with Hash::{hash_combine, hash}

///|
pub extend MediaSession_Callback with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSession_Callback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaSession_Callback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSession_Callback with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSession_Callback {
  fn as_media_session_callback(Self) -> MediaSession_Callback
}

///|
pub impl IsMediaSession_Callback for MediaSession_Callback with fn as_media_session_callback(
  self,
) {
  self
}

///|
pub extend MediaSession_Callback with IsMediaSession_Callback::{
  as_media_session_callback,
}

///|
pub impl @JavaLang.IsObject for MediaSession_Callback with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSession_Callback with @JavaLang.IsObject::{as_object}

///|
let m_media_session_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#Callback()>
pub fn MediaSession_Callback::new() -> MediaSession_Callback {
  let made = m_media_session_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaSession_Callback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaSession_Callback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_session_callback__on_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onCommand", b"(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onCommand(java.lang.String,%20android.os.Bundle,%20android.os.ResultReceiver)>
pub fn[T1 : @AndroidOs.IsBundle, T2 : @AndroidOs.IsResultReceiver] MediaSession_Callback::on_command(
  self : MediaSession_Callback,
  command : String,
  args_ : T1?,
  cb : T2?,
) -> Unit {
  let args = m_media_session_callback__on_command.borrow_args(3)
  args.set_string(0, command)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  let held2 = match cb {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_result_receiver().as_jobject()
  }
  args.set_obj(2, held2)
  m_media_session_callback__on_command.invoke_void(self.0, args)
  args.drop_locals()
  m_media_session_callback__on_command.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_media_session_callback__on_custom_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onCustomAction", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onCustomAction(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaSession_Callback::on_custom_action(
  self : MediaSession_Callback,
  action : String,
  extras : T?,
) -> Unit {
  let args = m_media_session_callback__on_custom_action.borrow_args(2)
  args.set_string(0, action)
  let held1 = match extras {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_session_callback__on_custom_action.invoke_void(self.0, args)
  args.drop_locals()
  m_media_session_callback__on_custom_action.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_session_callback__on_fast_forward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onFastForward", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onFastForward()>
pub fn MediaSession_Callback::on_fast_forward(
  self : MediaSession_Callback,
) -> Unit {
  m_media_session_callback__on_fast_forward.invoke_void_0(self.0)
}

///|
let m_media_session_callback__on_media_button_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onMediaButtonEvent", b"(Landroid/content/Intent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onMediaButtonEvent(android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] MediaSession_Callback::on_media_button_event(
  self : MediaSession_Callback,
  media_button_intent : T,
) -> Bool {
  let value = m_media_session_callback__on_media_button_event.invoke_bool_obj(
    self.0,
    media_button_intent.as_intent().as_jobject(),
  )
  value
}

///|
let m_media_session_callback__on_pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onPause", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onPause()>
pub fn MediaSession_Callback::on_pause(self : MediaSession_Callback) -> Unit {
  m_media_session_callback__on_pause.invoke_void_0(self.0)
}

///|
let m_media_session_callback__on_play : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onPlay", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onPlay()>
pub fn MediaSession_Callback::on_play(self : MediaSession_Callback) -> Unit {
  m_media_session_callback__on_play.invoke_void_0(self.0)
}

///|
let m_media_session_callback__on_play_from_media_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onPlayFromMediaId", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onPlayFromMediaId(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaSession_Callback::on_play_from_media_id(
  self : MediaSession_Callback,
  media_id : String,
  extras : T,
) -> Unit {
  let args = m_media_session_callback__on_play_from_media_id.borrow_args(2)
  args.set_string(0, media_id)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_media_session_callback__on_play_from_media_id.invoke_void(self.0, args)
  args.drop_locals()
  m_media_session_callback__on_play_from_media_id.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_session_callback__on_play_from_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onPlayFromSearch", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onPlayFromSearch(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaSession_Callback::on_play_from_search(
  self : MediaSession_Callback,
  query : String,
  extras : T,
) -> Unit {
  let args = m_media_session_callback__on_play_from_search.borrow_args(2)
  args.set_string(0, query)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_media_session_callback__on_play_from_search.invoke_void(self.0, args)
  args.drop_locals()
  m_media_session_callback__on_play_from_search.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_session_callback__on_play_from_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onPlayFromUri", b"(Landroid/net/Uri;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onPlayFromUri(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] MediaSession_Callback::on_play_from_uri(
  self : MediaSession_Callback,
  uri : T0,
  extras : T1,
) -> Unit {
  m_media_session_callback__on_play_from_uri.invoke_void_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_media_session_callback__on_prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onPrepare", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onPrepare()>
pub fn MediaSession_Callback::on_prepare(self : MediaSession_Callback) -> Unit {
  m_media_session_callback__on_prepare.invoke_void_0(self.0)
}

///|
let m_media_session_callback__on_prepare_from_media_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onPrepareFromMediaId", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onPrepareFromMediaId(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaSession_Callback::on_prepare_from_media_id(
  self : MediaSession_Callback,
  media_id : String,
  extras : T,
) -> Unit {
  let args = m_media_session_callback__on_prepare_from_media_id.borrow_args(2)
  args.set_string(0, media_id)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_media_session_callback__on_prepare_from_media_id.invoke_void(self.0, args)
  args.drop_locals()
  m_media_session_callback__on_prepare_from_media_id.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_session_callback__on_prepare_from_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onPrepareFromSearch", b"(Ljava/lang/String;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onPrepareFromSearch(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaSession_Callback::on_prepare_from_search(
  self : MediaSession_Callback,
  query : String,
  extras : T,
) -> Unit {
  let args = m_media_session_callback__on_prepare_from_search.borrow_args(2)
  args.set_string(0, query)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_media_session_callback__on_prepare_from_search.invoke_void(self.0, args)
  args.drop_locals()
  m_media_session_callback__on_prepare_from_search.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_session_callback__on_prepare_from_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onPrepareFromUri", b"(Landroid/net/Uri;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onPrepareFromUri(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] MediaSession_Callback::on_prepare_from_uri(
  self : MediaSession_Callback,
  uri : T0,
  extras : T1,
) -> Unit {
  m_media_session_callback__on_prepare_from_uri.invoke_void_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_media_session_callback__on_rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onRewind", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onRewind()>
pub fn MediaSession_Callback::on_rewind(self : MediaSession_Callback) -> Unit {
  m_media_session_callback__on_rewind.invoke_void_0(self.0)
}

///|
let m_media_session_callback__on_seek_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onSeekTo", b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onSeekTo(long)>
pub fn MediaSession_Callback::on_seek_to(
  self : MediaSession_Callback,
  pos : Int64,
) -> Unit {
  m_media_session_callback__on_seek_to.invoke_void_i64(self.0, pos)
}

///|
let m_media_session_callback__on_set_playback_speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onSetPlaybackSpeed", b"(F)V",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onSetPlaybackSpeed(float)>
pub fn MediaSession_Callback::on_set_playback_speed(
  self : MediaSession_Callback,
  speed : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_session_callback__on_set_playback_speed.invoke_void_f32(self.0, speed)
}

///|
pub fn MediaSession_Callback::on_set_playback_speed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session_callback__on_set_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onSetRating", b"(Landroid/media/Rating;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onSetRating(android.media.Rating)>
pub fn MediaSession_Callback::on_set_rating(
  self : MediaSession_Callback,
  rating : @JniRuntime.JObject,
) -> Unit {
  m_media_session_callback__on_set_rating.invoke_void_obj(
    self.0,
    rating.as_jobject(),
  )
}

///|
let m_media_session_callback__on_skip_to_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onSkipToNext", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onSkipToNext()>
pub fn MediaSession_Callback::on_skip_to_next(
  self : MediaSession_Callback,
) -> Unit {
  m_media_session_callback__on_skip_to_next.invoke_void_0(self.0)
}

///|
let m_media_session_callback__on_skip_to_previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onSkipToPrevious", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onSkipToPrevious()>
pub fn MediaSession_Callback::on_skip_to_previous(
  self : MediaSession_Callback,
) -> Unit {
  m_media_session_callback__on_skip_to_previous.invoke_void_0(self.0)
}

///|
let m_media_session_callback__on_skip_to_queue_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onSkipToQueueItem", b"(J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onSkipToQueueItem(long)>
pub fn MediaSession_Callback::on_skip_to_queue_item(
  self : MediaSession_Callback,
  id : Int64,
) -> Unit {
  m_media_session_callback__on_skip_to_queue_item.invoke_void_i64(self.0, id)
}

///|
let m_media_session_callback__on_stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSession$Callback", b"onStop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSession.Callback#onStop()>
pub fn MediaSession_Callback::on_stop(self : MediaSession_Callback) -> Unit {
  m_media_session_callback__on_stop.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSession_Callback::cast(
  obj : T,
) -> MediaSession_Callback? {
  @JniRuntime.cast(obj.as_jobject())
}
