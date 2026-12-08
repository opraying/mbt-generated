///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls>
/// java: android.media.session.MediaController$TransportControls
pub struct MediaController_TransportControls(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaController_TransportControls with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaController_TransportControls with fn from_jobject(
  obj,
) {
  MediaController_TransportControls(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaController_TransportControls with fn static_class_name() {
  Some(b"android/media/session/MediaController$TransportControls")
}

///|
pub impl Eq for MediaController_TransportControls with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaController_TransportControls with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaController_TransportControls with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaController_TransportControls with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaController_TransportControls with Eq::{equal, not_equal}

///|
pub extend MediaController_TransportControls with Hash::{hash_combine, hash}

///|
pub extend MediaController_TransportControls with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaController_TransportControls with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaController_TransportControls",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaController_TransportControls with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaController_TransportControls {
  fn as_media_controller_transport_controls(Self) -> MediaController_TransportControls
}

///|
pub impl IsMediaController_TransportControls for MediaController_TransportControls with fn as_media_controller_transport_controls(
  self,
) {
  self
}

///|
pub extend MediaController_TransportControls with IsMediaController_TransportControls::{
  as_media_controller_transport_controls,
}

///|
pub impl @JavaLang.IsObject for MediaController_TransportControls with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaController_TransportControls with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_controller_transport_controls__fast_forward : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"fastForward", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#fastForward()>
pub fn MediaController_TransportControls::fast_forward(
  self : MediaController_TransportControls,
) -> Unit {
  m_media_controller_transport_controls__fast_forward.invoke_void_0(self.0)
}

///|
let m_media_controller_transport_controls__pause : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"pause", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#pause()>
pub fn MediaController_TransportControls::pause(
  self : MediaController_TransportControls,
) -> Unit {
  m_media_controller_transport_controls__pause.invoke_void_0(self.0)
}

///|
let m_media_controller_transport_controls__play : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"play", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#play()>
pub fn MediaController_TransportControls::play(
  self : MediaController_TransportControls,
) -> Unit {
  m_media_controller_transport_controls__play.invoke_void_0(self.0)
}

///|
let m_media_controller_transport_controls__play_from_media_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"playFromMediaId",
  b"(Ljava/lang/String;Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#playFromMediaId(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaController_TransportControls::play_from_media_id(
  self : MediaController_TransportControls,
  media_id : String,
  extras : T,
) -> Unit {
  let args = m_media_controller_transport_controls__play_from_media_id.borrow_args(
    2,
  )
  args.set_string(0, media_id)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_media_controller_transport_controls__play_from_media_id.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_controller_transport_controls__play_from_media_id.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_controller_transport_controls__play_from_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"playFromSearch",
  b"(Ljava/lang/String;Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#playFromSearch(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaController_TransportControls::play_from_search(
  self : MediaController_TransportControls,
  query : String,
  extras : T,
) -> Unit {
  let args = m_media_controller_transport_controls__play_from_search.borrow_args(
    2,
  )
  args.set_string(0, query)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_media_controller_transport_controls__play_from_search.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_controller_transport_controls__play_from_search.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_controller_transport_controls__play_from_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"playFromUri", b"(Landroid/net/Uri;Landroid/os/Bundle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#playFromUri(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] MediaController_TransportControls::play_from_uri(
  self : MediaController_TransportControls,
  uri : T0,
  extras : T1,
) -> Unit {
  m_media_controller_transport_controls__play_from_uri.invoke_void_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_media_controller_transport_controls__prepare : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"prepare", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#prepare()>
pub fn MediaController_TransportControls::prepare(
  self : MediaController_TransportControls,
) -> Unit {
  m_media_controller_transport_controls__prepare.invoke_void_0(self.0)
}

///|
let m_media_controller_transport_controls__prepare_from_media_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"prepareFromMediaId",
  b"(Ljava/lang/String;Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#prepareFromMediaId(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaController_TransportControls::prepare_from_media_id(
  self : MediaController_TransportControls,
  media_id : String,
  extras : T,
) -> Unit {
  let args = m_media_controller_transport_controls__prepare_from_media_id.borrow_args(
    2,
  )
  args.set_string(0, media_id)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_media_controller_transport_controls__prepare_from_media_id.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_controller_transport_controls__prepare_from_media_id.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_controller_transport_controls__prepare_from_search : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"prepareFromSearch",
  b"(Ljava/lang/String;Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#prepareFromSearch(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaController_TransportControls::prepare_from_search(
  self : MediaController_TransportControls,
  query : String,
  extras : T,
) -> Unit {
  let args = m_media_controller_transport_controls__prepare_from_search.borrow_args(
    2,
  )
  args.set_string(0, query)
  let held1 = extras.as_bundle().as_jobject()
  args.set_obj(1, held1)
  m_media_controller_transport_controls__prepare_from_search.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_controller_transport_controls__prepare_from_search.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_controller_transport_controls__prepare_from_uri : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"prepareFromUri",
  b"(Landroid/net/Uri;Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#prepareFromUri(android.net.Uri,%20android.os.Bundle)>
pub fn[T0 : @AndroidNet.IsUri, T1 : @AndroidOs.IsBundle] MediaController_TransportControls::prepare_from_uri(
  self : MediaController_TransportControls,
  uri : T0,
  extras : T1,
) -> Unit {
  m_media_controller_transport_controls__prepare_from_uri.invoke_void_obj_obj(
    self.0,
    uri.as_uri().as_jobject(),
    extras.as_bundle().as_jobject(),
  )
}

///|
let m_media_controller_transport_controls__rewind : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"rewind", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#rewind()>
pub fn MediaController_TransportControls::rewind(
  self : MediaController_TransportControls,
) -> Unit {
  m_media_controller_transport_controls__rewind.invoke_void_0(self.0)
}

///|
let m_media_controller_transport_controls__seek_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"seekTo", b"(J)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#seekTo(long)>
pub fn MediaController_TransportControls::seek_to(
  self : MediaController_TransportControls,
  pos : Int64,
) -> Unit {
  m_media_controller_transport_controls__seek_to.invoke_void_i64(self.0, pos)
}

///|
let m_media_controller_transport_controls__send_custom_action : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"sendCustomAction",
  b"(Landroid/media/session/PlaybackState$CustomAction;Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#sendCustomAction(android.media.session.PlaybackState.CustomAction,%20android.os.Bundle)>
pub fn[T0 : IsPlaybackState_CustomAction, T1 : @AndroidOs.IsBundle] MediaController_TransportControls::send_custom_action(
  self : MediaController_TransportControls,
  custom_action : T0,
  args_ : T1?,
) -> Unit {
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  m_media_controller_transport_controls__send_custom_action.invoke_void_obj_obj(
    self.0,
    custom_action.as_playback_state_custom_action().as_jobject(),
    held1,
  )
}

///|
let m_media_controller_transport_controls__send_custom_action_string_bundle : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"sendCustomAction",
  b"(Ljava/lang/String;Landroid/os/Bundle;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#sendCustomAction(java.lang.String,%20android.os.Bundle)>
pub fn[T : @AndroidOs.IsBundle] MediaController_TransportControls::send_custom_action_string_bundle(
  self : MediaController_TransportControls,
  action : String,
  args_ : T?,
) -> Unit {
  let args = m_media_controller_transport_controls__send_custom_action_string_bundle.borrow_args(
    2,
  )
  args.set_string(0, action)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_controller_transport_controls__send_custom_action_string_bundle.invoke_void(
    self.0,
    args,
  )
  args.drop_locals()
  m_media_controller_transport_controls__send_custom_action_string_bundle.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_media_controller_transport_controls__set_playback_speed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"setPlaybackSpeed",
  b"(F)V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#setPlaybackSpeed(float)>
pub fn MediaController_TransportControls::set_playback_speed(
  self : MediaController_TransportControls,
  speed : Float,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_controller_transport_controls__set_playback_speed.invoke_void_f32(
    self.0,
    speed,
  )
}

///|
pub fn MediaController_TransportControls::set_playback_speed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller_transport_controls__set_rating : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"setRating", b"(Landroid/media/Rating;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#setRating(android.media.Rating)>
pub fn MediaController_TransportControls::set_rating(
  self : MediaController_TransportControls,
  rating : @JniRuntime.JObject,
) -> Unit {
  m_media_controller_transport_controls__set_rating.invoke_void_obj(
    self.0,
    rating.as_jobject(),
  )
}

///|
let m_media_controller_transport_controls__skip_to_next : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"skipToNext", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#skipToNext()>
pub fn MediaController_TransportControls::skip_to_next(
  self : MediaController_TransportControls,
) -> Unit {
  m_media_controller_transport_controls__skip_to_next.invoke_void_0(self.0)
}

///|
let m_media_controller_transport_controls__skip_to_previous : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"skipToPrevious",
  b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#skipToPrevious()>
pub fn MediaController_TransportControls::skip_to_previous(
  self : MediaController_TransportControls,
) -> Unit {
  m_media_controller_transport_controls__skip_to_previous.invoke_void_0(self.0)
}

///|
let m_media_controller_transport_controls__skip_to_queue_item : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"skipToQueueItem",
  b"(J)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#skipToQueueItem(long)>
pub fn MediaController_TransportControls::skip_to_queue_item(
  self : MediaController_TransportControls,
  id : Int64,
) -> Unit {
  m_media_controller_transport_controls__skip_to_queue_item.invoke_void_i64(
    self.0,
    id,
  )
}

///|
let m_media_controller_transport_controls__stop : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController$TransportControls", b"stop", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController.TransportControls#stop()>
pub fn MediaController_TransportControls::stop(
  self : MediaController_TransportControls,
) -> Unit {
  m_media_controller_transport_controls__stop.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaController_TransportControls::cast(
  obj : T,
) -> MediaController_TransportControls? {
  @JniRuntime.cast(obj.as_jobject())
}
