/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2>
/// java: android.media.MediaSession2
pub struct MediaSession2(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for MediaSession2 with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for MediaSession2 with from_jobject(obj) {
  MediaSession2(obj)
}

pub impl @JniRuntime.JavaObject for MediaSession2 with static_class_name() {
  Some(b"android/media/MediaSession2")
}

pub impl Eq for MediaSession2 with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for MediaSession2 with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for MediaSession2 with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend MediaSession2 with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend MediaSession2 with Eq::{equal, not_equal}

pub extend MediaSession2 with Hash::{hash_combine, hash}

pub extend MediaSession2 with Show::{output, to_string}

pub impl @debug.Debug for MediaSession2 with to_repr(self) {
  @debug.Repr::opaque_("MediaSession2", @debug.Repr::literal(self.0.to_string()))
}

pub extend MediaSession2 with @debug.Debug::{to_repr}

pub(open) trait IsMediaSession2 {
  as_media_session2(Self) -> MediaSession2
}

pub impl IsMediaSession2 for MediaSession2 with as_media_session2(self) {
  self
}

pub extend MediaSession2 with IsMediaSession2::{as_media_session2}

pub impl @JavaLang.IsAutoCloseable for MediaSession2 with as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

pub extend MediaSession2 with @JavaLang.IsAutoCloseable::{as_auto_closeable}

pub impl @JavaLang.IsObject for MediaSession2 with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend MediaSession2 with @JavaLang.IsObject::{as_object}

let m_media_session2__broadcast_session_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2", b"broadcastSessionCommand", b"(Landroid/media/Session2Command;Landroid/os/Bundle;)V", false)
/// Broadcasts a session command to all the connected controllers
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2#broadcastSessionCommand(android.media.Session2Command,%20android.os.Bundle)>
pub fn[T0 : IsSession2Command, T1 : @AndroidOs.IsBundle] MediaSession2::broadcast_session_command(self : MediaSession2, command : T0, args_ : T1?) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session2__broadcast_session_command.borrow_args(2)
  let held0 = command.as_session2command().as_jobject()
  args.set_obj(0, held0)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(1, held1)
  m_media_session2__broadcast_session_command.invoke_void(self.0, args)
  m_media_session2__broadcast_session_command.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaSession2::broadcast_session_command_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2__cancel_session_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2", b"cancelSessionCommand", b"(Landroid/media/MediaSession2$ControllerInfo;Ljava/lang/Object;)V", false)
/// Cancels the session command previously sent.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2#cancelSessionCommand(android.media.MediaSession2.ControllerInfo,%20java.lang.Object)>
pub fn[T0 : IsMediaSession2_ControllerInfo, T1 : @JavaLang.IsObject] MediaSession2::cancel_session_command(self : MediaSession2, controller : T0, token : T1) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session2__cancel_session_command.borrow_args(2)
  let held0 = controller.as_media_session2_controller_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = token.as_object().as_jobject()
  args.set_obj(1, held1)
  m_media_session2__cancel_session_command.invoke_void(self.0, args)
  m_media_session2__cancel_session_command.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}
pub fn MediaSession2::cancel_session_command_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2", b"close", b"()V", false)
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2#close()>
pub fn MediaSession2::close(self : MediaSession2) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_session2__close.invoke_void_0(self.0)
}
pub fn MediaSession2::close_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2__connected_controllers : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2", b"getConnectedControllers", b"()Ljava/util/List;", false)
/// Gets the list of the connected controllers
/// signature: ()Ljava/util/List<Landroid/media/MediaSession2$ControllerInfo;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2#getConnectedControllers()>
pub fn MediaSession2::connected_controllers(self : MediaSession2) -> @JavaUtil.List[MediaSession2_ControllerInfo] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2__connected_controllers.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}
pub fn MediaSession2::connected_controllers_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2", b"getId", b"()Ljava/lang/String;", false)
/// Returns the session ID
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2#getId()>
pub fn MediaSession2::id(self : MediaSession2) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}
pub fn MediaSession2::id_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2__is_playback_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2", b"isPlaybackActive", b"()Z", false)
/// Returns whether the playback is active (i.e.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2#isPlaybackActive()>
pub fn MediaSession2::is_playback_active(self : MediaSession2) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2__is_playback_active.invoke_bool_0(self.0)
  value
}
pub fn MediaSession2::is_playback_active_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2__send_session_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2", b"sendSessionCommand", b"(Landroid/media/MediaSession2$ControllerInfo;Landroid/media/Session2Command;Landroid/os/Bundle;)Ljava/lang/Object;", false)
/// Sends a session command to a specific controller
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2#sendSessionCommand(android.media.MediaSession2.ControllerInfo,%20android.media.Session2Command,%20android.os.Bundle)>
pub fn[T0 : IsMediaSession2_ControllerInfo, T1 : IsSession2Command, T2 : @AndroidOs.IsBundle] MediaSession2::send_session_command(self : MediaSession2, controller : T0, command : T1, args_ : T2?) -> @JavaLang.Object raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_session2__send_session_command.borrow_args(3)
  let held0 = controller.as_media_session2_controller_info().as_jobject()
  args.set_obj(0, held0)
  let held1 = command.as_session2command().as_jobject()
  args.set_obj(1, held1)
  let held2 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_media_session2__send_session_command.invoke_obj(self.0, args)
  m_media_session2__send_session_command.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}
pub fn MediaSession2::send_session_command_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2__set_playback_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2", b"setPlaybackActive", b"(Z)V", false)
/// Sets whether the playback is active (i.e.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2#setPlaybackActive(boolean)>
pub fn MediaSession2::set_playback_active(self : MediaSession2, playback_active : Bool) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_session2__set_playback_active.invoke_void_bool(self.0, playback_active)
}
pub fn MediaSession2::set_playback_active_available() -> Bool {
  @JniRuntime.api_available(29)
}

let m_media_session2__token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/media/MediaSession2", b"getToken", b"()Landroid/media/Session2Token;", false)
/// Returns the `Session2Token` for creating `MediaController2`.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2#getToken()>
pub fn MediaSession2::token(self : MediaSession2) -> Session2Token raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2__token.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Session2Token::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Session2Token::from_jobject(obj)
  }
}
pub fn MediaSession2::token_available() -> Bool {
  @JniRuntime.api_available(29)
}

pub fn[T : @JniRuntime.JavaObject] MediaSession2::cast(obj : T) -> MediaSession2? {
  @JniRuntime.cast(obj.as_jobject())
}

