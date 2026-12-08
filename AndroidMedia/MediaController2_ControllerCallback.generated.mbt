///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.ControllerCallback>
/// java: android.media.MediaController2$ControllerCallback
pub struct MediaController2_ControllerCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaController2_ControllerCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaController2_ControllerCallback with fn from_jobject(
  obj,
) {
  MediaController2_ControllerCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaController2_ControllerCallback with fn static_class_name() {
  Some(b"android/media/MediaController2$ControllerCallback")
}

///|
pub impl Eq for MediaController2_ControllerCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaController2_ControllerCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaController2_ControllerCallback with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaController2_ControllerCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaController2_ControllerCallback with Eq::{equal, not_equal}

///|
pub extend MediaController2_ControllerCallback with Hash::{hash_combine, hash}

///|
pub extend MediaController2_ControllerCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaController2_ControllerCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaController2_ControllerCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaController2_ControllerCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaController2_ControllerCallback {
  fn as_media_controller2_controller_callback(Self) -> MediaController2_ControllerCallback
}

///|
pub impl IsMediaController2_ControllerCallback for MediaController2_ControllerCallback with fn as_media_controller2_controller_callback(
  self,
) {
  self
}

///|
pub extend MediaController2_ControllerCallback with IsMediaController2_ControllerCallback::{
  as_media_controller2_controller_callback,
}

///|
pub impl @JavaLang.IsObject for MediaController2_ControllerCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaController2_ControllerCallback with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_controller2_controller_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2$ControllerCallback", b"<init>", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.ControllerCallback#ControllerCallback()>
pub fn MediaController2_ControllerCallback::new() -> MediaController2_ControllerCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_media_controller2_controller_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaController2_ControllerCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaController2_ControllerCallback::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn MediaController2_ControllerCallback::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2_controller_callback__on_command_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2$ControllerCallback", b"onCommandResult", b"(Landroid/media/MediaController2;Ljava/lang/Object;Landroid/media/Session2Command;Landroid/media/Session2Command$Result;)V",
  false,
)

///|
/// Called when the command sent to the connected session is finished.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.ControllerCallback#onCommandResult(android.media.MediaController2,%20java.lang.Object,%20android.media.Session2Command,%20android.media.Session2Command.Result)>
pub fn[
  T0 : IsMediaController2,
  T1 : @JavaLang.IsObject,
  T2 : IsSession2Command,
  T3 : IsSession2Command_Result,
] MediaController2_ControllerCallback::on_command_result(
  self : MediaController2_ControllerCallback,
  controller : T0,
  token : T1,
  command : T2,
  result : T3,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_controller2_controller_callback__on_command_result.borrow_args(
    4,
  )
  let held0 = controller.as_media_controller2().as_jobject()
  args.set_obj(0, held0)
  let held1 = token.as_object().as_jobject()
  args.set_obj(1, held1)
  let held2 = command.as_session2command().as_jobject()
  args.set_obj(2, held2)
  let held3 = result.as_session2command_result().as_jobject()
  args.set_obj(3, held3)
  m_media_controller2_controller_callback__on_command_result.invoke_void(
    self.0,
    args,
  )
  m_media_controller2_controller_callback__on_command_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
}

///|
pub fn MediaController2_ControllerCallback::on_command_result_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2_controller_callback__on_connected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2$ControllerCallback", b"onConnected", b"(Landroid/media/MediaController2;Landroid/media/Session2CommandGroup;)V",
  false,
)

///|
/// Called when the controller is successfully connected to the session.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.ControllerCallback#onConnected(android.media.MediaController2,%20android.media.Session2CommandGroup)>
pub fn[T0 : IsMediaController2, T1 : IsSession2CommandGroup] MediaController2_ControllerCallback::on_connected(
  self : MediaController2_ControllerCallback,
  controller : T0,
  allowed_commands : T1,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_controller2_controller_callback__on_connected.invoke_void_obj_obj(
    self.0,
    controller.as_media_controller2().as_jobject(),
    allowed_commands.as_session2command_group().as_jobject(),
  )
}

///|
pub fn MediaController2_ControllerCallback::on_connected_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2_controller_callback__on_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2$ControllerCallback", b"onDisconnected", b"(Landroid/media/MediaController2;)V",
  false,
)

///|
/// Called when the session refuses the controller or the controller is disconnected from the session.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.ControllerCallback#onDisconnected(android.media.MediaController2)>
pub fn[T : IsMediaController2] MediaController2_ControllerCallback::on_disconnected(
  self : MediaController2_ControllerCallback,
  controller : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_controller2_controller_callback__on_disconnected.invoke_void_obj(
    self.0,
    controller.as_media_controller2().as_jobject(),
  )
}

///|
pub fn MediaController2_ControllerCallback::on_disconnected_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2_controller_callback__on_playback_active_changed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2$ControllerCallback", b"onPlaybackActiveChanged",
  b"(Landroid/media/MediaController2;Z)V", false,
)

///|
/// Called when the session's playback activeness is changed.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.ControllerCallback#onPlaybackActiveChanged(android.media.MediaController2,%20boolean)>
pub fn[T : IsMediaController2] MediaController2_ControllerCallback::on_playback_active_changed(
  self : MediaController2_ControllerCallback,
  controller : T,
  playback_active : Bool,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_controller2_controller_callback__on_playback_active_changed.borrow_args(
    2,
  )
  let held0 = controller.as_media_controller2().as_jobject()
  args.set_obj(0, held0)
  args.set_bool(1, playback_active)
  m_media_controller2_controller_callback__on_playback_active_changed.invoke_void(
    self.0,
    args,
  )
  m_media_controller2_controller_callback__on_playback_active_changed.release_args()
  @JniRuntime.keepalive(held0)
}

///|
pub fn MediaController2_ControllerCallback::on_playback_active_changed_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2_controller_callback__on_session_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2$ControllerCallback", b"onSessionCommand", b"(Landroid/media/MediaController2;Landroid/media/Session2Command;Landroid/os/Bundle;)Landroid/media/Session2Command$Result;",
  false,
)

///|
/// Called when the connected session sent a session command.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2.ControllerCallback#onSessionCommand(android.media.MediaController2,%20android.media.Session2Command,%20android.os.Bundle)>
pub fn[
  T0 : IsMediaController2,
  T1 : IsSession2Command,
  T2 : @AndroidOs.IsBundle,
] MediaController2_ControllerCallback::on_session_command(
  self : MediaController2_ControllerCallback,
  controller : T0,
  command : T1,
  args_ : T2?,
) -> Session2Command_Result? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_controller2_controller_callback__on_session_command.borrow_args(
    3,
  )
  let held0 = controller.as_media_controller2().as_jobject()
  args.set_obj(0, held0)
  let held1 = command.as_session2command().as_jobject()
  args.set_obj(1, held1)
  let held2 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_media_controller2_controller_callback__on_session_command.invoke_obj(
    self.0,
    args,
  )
  m_media_controller2_controller_callback__on_session_command.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(Session2Command_Result::from_jobject(obj))
  }
}

///|
pub fn MediaController2_ControllerCallback::on_session_command_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaController2_ControllerCallback::cast(
  obj : T,
) -> MediaController2_ControllerCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
