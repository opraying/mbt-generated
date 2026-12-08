///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController>
/// java: android.media.session.MediaController
pub struct MediaController(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaController with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaController with fn from_jobject(obj) {
  MediaController(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaController with fn static_class_name() {
  Some(b"android/media/session/MediaController")
}

///|
pub impl Eq for MediaController with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaController with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaController with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaController with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaController with Eq::{equal, not_equal}

///|
pub extend MediaController with Hash::{hash_combine, hash}

///|
pub extend MediaController with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaController with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaController",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaController with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaController {
  fn as_media_controller(Self) -> MediaController
}

///|
pub impl IsMediaController for MediaController with fn as_media_controller(self) {
  self
}

///|
pub extend MediaController with IsMediaController::{as_media_controller}

///|
pub impl @JavaLang.IsObject for MediaController with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaController with @JavaLang.IsObject::{as_object}

///|
let m_media_controller__adjust_volume : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"adjustVolume", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#adjustVolume(int,%20int)>
pub fn MediaController::adjust_volume(
  self : MediaController,
  direction : Int32,
  flags : Int32,
) -> Unit {
  m_media_controller__adjust_volume.invoke_void_i32_i32(
    self.0,
    direction,
    flags,
  )
}

///|
let m_media_controller__dispatch_media_button_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"dispatchMediaButtonEvent", b"(Landroid/view/KeyEvent;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#dispatchMediaButtonEvent(android.view.KeyEvent)>
pub fn MediaController::dispatch_media_button_event(
  self : MediaController,
  key_event : @JniRuntime.JObject,
) -> Bool {
  let value = m_media_controller__dispatch_media_button_event.invoke_bool_obj(
    self.0,
    key_event.as_jobject(),
  )
  value
}

///|
let m_media_controller__extras : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getExtras", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getExtras()>
pub fn MediaController::extras(self : MediaController) -> @AndroidOs.Bundle? {
  let value = m_media_controller__extras.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.Bundle::from_jobject(obj))
  }
}

///|
let m_media_controller__flags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getFlags", b"()J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getFlags()>
pub fn MediaController::flags(self : MediaController) -> Int64 {
  let value = m_media_controller__flags.invoke_i64_0(self.0)
  value
}

///|
let m_media_controller__metadata : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getMetadata", b"()Landroid/media/MediaMetadata;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getMetadata()>
pub fn MediaController::metadata(
  self : MediaController,
) -> @JniRuntime.JObject? {
  let value = m_media_controller__metadata.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_media_controller__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"<init>", b"(Landroid/content/Context;Landroid/media/session/MediaSession$Token;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#MediaController(android.content.Context,%20android.media.session.MediaSession.Token)>
pub fn[T0 : @AndroidContent.IsContext, T1 : IsMediaSession_Token] MediaController::new(
  context : T0,
  token : T1,
) -> MediaController {
  let args = m_media_controller__new.borrow_args(2)
  let held0 = context.as_context().as_jobject()
  args.set_obj(0, held0)
  let held1 = token.as_media_session_token().as_jobject()
  args.set_obj(1, held1)
  let made = m_media_controller__new.invoke_new(args)
  m_media_controller__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => MediaController::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaController::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_media_controller__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getPackageName()>
pub fn MediaController::package_name(self : MediaController) -> String? {
  let value = m_media_controller__package_name.invoke_string_0(self.0)
  value
}

///|
let m_media_controller__playback_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getPlaybackInfo", b"()Landroid/media/session/MediaController$PlaybackInfo;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getPlaybackInfo()>
pub fn MediaController::playback_info(
  self : MediaController,
) -> MediaController_PlaybackInfo {
  let value = m_media_controller__playback_info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaController_PlaybackInfo::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaController_PlaybackInfo::from_jobject(obj)
  }
}

///|
let m_media_controller__playback_state : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getPlaybackState", b"()Landroid/media/session/PlaybackState;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getPlaybackState()>
pub fn MediaController::playback_state(
  self : MediaController,
) -> PlaybackState? {
  let value = m_media_controller__playback_state.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(PlaybackState::from_jobject(obj))
  }
}

///|
let m_media_controller__queue : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getQueue", b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Landroid/media/session/MediaSession$QueueItem;>;
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getQueue()>
pub fn MediaController::queue(
  self : MediaController,
) -> @JavaUtil.List[MediaSession_QueueItem]? {
  let value = m_media_controller__queue.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.List::from_jobject(obj))
  }
}

///|
let m_media_controller__queue_title : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getQueueTitle", b"()Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getQueueTitle()>
pub fn MediaController::queue_title(
  self : MediaController,
) -> @JavaLang.CharSequence? {
  let value = m_media_controller__queue_title.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.CharSequence::from_jobject(obj))
  }
}

///|
let m_media_controller__rating_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getRatingType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getRatingType()>
pub fn MediaController::rating_type(self : MediaController) -> Int32 {
  let value = m_media_controller__rating_type.invoke_i32_0(self.0)
  value
}

///|
let m_media_controller__register_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"registerCallback", b"(Landroid/media/session/MediaController$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#registerCallback(android.media.session.MediaController.Callback)>
pub fn[T : IsMediaController_Callback] MediaController::register_callback(
  self : MediaController,
  callback : T,
) -> Unit {
  m_media_controller__register_callback.invoke_void_obj(
    self.0,
    callback.as_media_controller_callback().as_jobject(),
  )
}

///|
let m_media_controller__register_callback_handler : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"registerCallback", b"(Landroid/media/session/MediaController$Callback;Landroid/os/Handler;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#registerCallback(android.media.session.MediaController.Callback,%20android.os.Handler)>
pub fn[T0 : IsMediaController_Callback, T1 : @AndroidOs.IsHandler] MediaController::register_callback_handler(
  self : MediaController,
  callback : T0,
  handler : T1?,
) -> Unit {
  let held1 = match handler {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_handler().as_jobject()
  }
  m_media_controller__register_callback_handler.invoke_void_obj_obj(
    self.0,
    callback.as_media_controller_callback().as_jobject(),
    held1,
  )
}

///|
let m_media_controller__send_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"sendCommand", b"(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/ResultReceiver;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#sendCommand(java.lang.String,%20android.os.Bundle,%20android.os.ResultReceiver)>
pub fn[T1 : @AndroidOs.IsBundle, T2 : @AndroidOs.IsResultReceiver] MediaController::send_command(
  self : MediaController,
  command : String,
  args_ : T1?,
  cb : T2?,
) -> Unit {
  let args = m_media_controller__send_command.borrow_args(3)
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
  m_media_controller__send_command.invoke_void(self.0, args)
  args.drop_locals()
  m_media_controller__send_command.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_media_controller__session_activity : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getSessionActivity", b"()Landroid/app/PendingIntent;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getSessionActivity()>
pub fn MediaController::session_activity(
  self : MediaController,
) -> @JniRuntime.JObject? {
  let value = m_media_controller__session_activity.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObject::from_jobject(obj))
  }
}

///|
let m_media_controller__session_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getSessionInfo", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getSessionInfo()>
pub fn MediaController::session_info(
  self : MediaController,
) -> @AndroidOs.Bundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_controller__session_info.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn MediaController::session_info_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller__session_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getSessionToken", b"()Landroid/media/session/MediaSession$Token;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getSessionToken()>
pub fn MediaController::session_token(
  self : MediaController,
) -> MediaSession_Token {
  let value = m_media_controller__session_token.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaSession_Token::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaSession_Token::from_jobject(obj)
  }
}

///|
let m_media_controller__set_volume_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"setVolumeTo", b"(II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#setVolumeTo(int,%20int)>
pub fn MediaController::set_volume_to(
  self : MediaController,
  value : Int32,
  flags : Int32,
) -> Unit {
  m_media_controller__set_volume_to.invoke_void_i32_i32(self.0, value, flags)
}

///|
let m_media_controller__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getTag", b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getTag()>
pub fn MediaController::tag(
  self : MediaController,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_controller__tag.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaController::tag_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_controller__transport_controls : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"getTransportControls", b"()Landroid/media/session/MediaController$TransportControls;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#getTransportControls()>
pub fn MediaController::transport_controls(
  self : MediaController,
) -> MediaController_TransportControls {
  let value = m_media_controller__transport_controls.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MediaController_TransportControls::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MediaController_TransportControls::from_jobject(obj)
  }
}

///|
let m_media_controller__unregister_callback : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaController", b"unregisterCallback", b"(Landroid/media/session/MediaController$Callback;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/media/session/MediaController#unregisterCallback(android.media.session.MediaController.Callback)>
pub fn[T : IsMediaController_Callback] MediaController::unregister_callback(
  self : MediaController,
  callback : T,
) -> Unit {
  m_media_controller__unregister_callback.invoke_void_obj(
    self.0,
    callback.as_media_controller_callback().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaController::cast(
  obj : T,
) -> MediaController? {
  @JniRuntime.cast(obj.as_jobject())
}
