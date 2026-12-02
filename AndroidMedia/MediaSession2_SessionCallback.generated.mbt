/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.SessionCallback>
/// java: android.media.MediaSession2$SessionCallback
pub struct MediaSession2_SessionCallback(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaSession2_SessionCallback with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaSession2_SessionCallback with from_jobject(obj) {
  MediaSession2_SessionCallback(obj)
}

pub impl @JniRuntime.JavaObject for MediaSession2_SessionCallback with static_class_name() {
  Some(b"android/media/MediaSession2$SessionCallback")
}

pub impl Eq for MediaSession2_SessionCallback with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaSession2_SessionCallback with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaSession2_SessionCallback with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaSession2_SessionCallback with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaSession2_SessionCallback with Eq::{equal, not_equal}

pub extend MediaSession2_SessionCallback with Hash::{hash_combine, hash}

pub extend MediaSession2_SessionCallback with Show::{output, to_string}

pub impl @debug.Debug for MediaSession2_SessionCallback with to_repr(self) {
  @debug.Repr::opaque_("MediaSession2_SessionCallback", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaSession2_SessionCallback with @debug.Debug::{to_repr}

pub(open) trait IsMediaSession2_SessionCallback {
  as_media_session2_session_callback(Self) -> MediaSession2_SessionCallback
}

pub impl IsMediaSession2_SessionCallback for MediaSession2_SessionCallback with as_media_session2_session_callback(self) {
  self
}

pub extend MediaSession2_SessionCallback with IsMediaSession2_SessionCallback::{as_media_session2_session_callback}

pub impl @JavaLang.IsObject for MediaSession2_SessionCallback with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaSession2_SessionCallback with @JavaLang.IsObject::{as_object}

let m_media_session2_session_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2$SessionCallback", b"<init>", b"()V", false)
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.SessionCallback#SessionCallback()>
pub fn MediaSession2_SessionCallback::new() -> MediaSession2_SessionCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let made = m_media_session2_session_callback__new.invoke_new_0()
  match made {
    Some(obj) => MediaSession2_SessionCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaSession2_SessionCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}
pub fn MediaSession2_SessionCallback::new_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2_session_callback__on_command_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2$SessionCallback", b"onCommandResult", b"(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;Ljava/lang/Object;Landroid/media/Session2Command;Landroid/media/Session2Command$Result;)V", false)
/// Called when the command sent to the controller is finished.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.SessionCallback#onCommandResult(android.media.MediaSession2,%20android.media.MediaSession2.ControllerInfo,%20java.lang.Object,%20android.media.Session2Command,%20android.media.Session2Command.Result)>
pub fn[T0 : IsMediaSession2, T1 : IsMediaSession2_ControllerInfo, T2 : @JavaLang.IsObject, T3 : IsSession2Command, T4 : IsSession2Command_Result] MediaSession2_SessionCallback::on_command_result(self : MediaSession2_SessionCallback, session : T0, controller : T1, token : T2, command : T3, result : T4) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session2_session_callback__on_command_result.borrow_args(5)
  let held0 = session.as_media_session2().as_jobject()
  args.set_obj(0, held0)
  let held1 = controller.as_media_session2_controller_info().as_jobject()
  args.set_obj(1, held1)
  let held2 = token.as_object().as_jobject()
  args.set_obj(2, held2)
  let held3 = command.as_session2command().as_jobject()
  args.set_obj(3, held3)
  let held4 = result.as_session2command_result().as_jobject()
  args.set_obj(4, held4)
  m_media_session2_session_callback__on_command_result.invoke_void(self.0, args)
  m_media_session2_session_callback__on_command_result.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  @JniRuntime.keepalive(held4)
}
pub fn MediaSession2_SessionCallback::on_command_result_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2_session_callback__on_connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2$SessionCallback", b"onConnect", b"(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;)Landroid/media/Session2CommandGroup;", false)
/// Called when a controller is created for this session.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.SessionCallback#onConnect(android.media.MediaSession2,%20android.media.MediaSession2.ControllerInfo)>
pub fn[T0 : IsMediaSession2, T1 : IsMediaSession2_ControllerInfo] MediaSession2_SessionCallback::on_connect(self : MediaSession2_SessionCallback, session : T0, controller : T1) -> Session2CommandGroup? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session2_session_callback__on_connect.borrow_args(2)
  let held0 = session.as_media_session2().as_jobject()
  args.set_obj(0, held0)
  let held1 = controller.as_media_session2_controller_info().as_jobject()
  args.set_obj(1, held1)
  let value = m_media_session2_session_callback__on_connect.invoke_obj(self.0, args)
  m_media_session2_session_callback__on_connect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(Session2CommandGroup::from_jobject(obj))
  }
}
pub fn MediaSession2_SessionCallback::on_connect_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2_session_callback__on_disconnected : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2$SessionCallback", b"onDisconnected", b"(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;)V", false)
/// Called when a controller is disconnected
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.SessionCallback#onDisconnected(android.media.MediaSession2,%20android.media.MediaSession2.ControllerInfo)>
pub fn[T0 : IsMediaSession2, T1 : IsMediaSession2_ControllerInfo] MediaSession2_SessionCallback::on_disconnected(self : MediaSession2_SessionCallback, session : T0, controller : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session2_session_callback__on_disconnected.borrow_args(2)
  let held0 = session.as_media_session2().as_jobject()
  args.set_obj(0, held0)
  let held1 = controller.as_media_session2_controller_info().as_jobject()
  args.set_obj(1, held1)
  m_media_session2_session_callback__on_disconnected.invoke_void(self.0, args)
  m_media_session2_session_callback__on_disconnected.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaSession2_SessionCallback::on_disconnected_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2_session_callback__on_post_connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2$SessionCallback", b"onPostConnect", b"(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;)V", false)
/// Called immediately after a controller is connected.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.SessionCallback#onPostConnect(android.media.MediaSession2,%20android.media.MediaSession2.ControllerInfo)>
pub fn[T0 : IsMediaSession2, T1 : IsMediaSession2_ControllerInfo] MediaSession2_SessionCallback::on_post_connect(self : MediaSession2_SessionCallback, session : T0, controller : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session2_session_callback__on_post_connect.borrow_args(2)
  let held0 = session.as_media_session2().as_jobject()
  args.set_obj(0, held0)
  let held1 = controller.as_media_session2_controller_info().as_jobject()
  args.set_obj(1, held1)
  m_media_session2_session_callback__on_post_connect.invoke_void(self.0, args)
  m_media_session2_session_callback__on_post_connect.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaSession2_SessionCallback::on_post_connect_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2_session_callback__on_session_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2$SessionCallback", b"onSessionCommand", b"(Landroid/media/MediaSession2;Landroid/media/MediaSession2$ControllerInfo;Landroid/media/Session2Command;Landroid/os/Bundle;)Landroid/media/Session2Command$Result;", false)
/// Called when a controller sent a session command.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.SessionCallback#onSessionCommand(android.media.MediaSession2,%20android.media.MediaSession2.ControllerInfo,%20android.media.Session2Command,%20android.os.Bundle)>
pub fn[T0 : IsMediaSession2, T1 : IsMediaSession2_ControllerInfo, T2 : IsSession2Command, T3 : @AndroidOs.IsBundle] MediaSession2_SessionCallback::on_session_command(self : MediaSession2_SessionCallback, session : T0, controller : T1, command : T2, args_ : T3?) -> Session2Command_Result? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session2_session_callback__on_session_command.borrow_args(4)
  let held0 = session.as_media_session2().as_jobject()
  args.set_obj(0, held0)
  let held1 = controller.as_media_session2_controller_info().as_jobject()
  args.set_obj(1, held1)
  let held2 = command.as_session2command().as_jobject()
  args.set_obj(2, held2)
  let held3 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(3, held3)
  let value = m_media_session2_session_callback__on_session_command.invoke_obj(self.0, args)
  m_media_session2_session_callback__on_session_command.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  match value {
    None => None
    Some(obj) => Some(Session2Command_Result::from_jobject(obj))
  }
}
pub fn MediaSession2_SessionCallback::on_session_command_available() -> Bool {
  @JniRuntime.api_available(29)
}

pub fn[T : @JniRuntime.JavaObject] MediaSession2_SessionCallback::cast(obj : T) -> MediaSession2_SessionCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

