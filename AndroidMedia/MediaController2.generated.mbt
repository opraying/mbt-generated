///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2>
/// java: android.media.MediaController2
pub struct MediaController2(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaController2 with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaController2 with fn from_jobject(obj) {
  MediaController2(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaController2 with fn static_class_name() {
  Some(b"android/media/MediaController2")
}

///|
pub impl Eq for MediaController2 with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaController2 with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaController2 with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaController2 with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaController2 with Eq::{equal, not_equal}

///|
pub extend MediaController2 with Hash::{hash_combine, hash}

///|
pub extend MediaController2 with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaController2 with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaController2",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaController2 with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaController2 {
  fn as_media_controller2(Self) -> MediaController2
}

///|
pub impl IsMediaController2 for MediaController2 with fn as_media_controller2(
  self,
) {
  self
}

///|
pub extend MediaController2 with IsMediaController2::{as_media_controller2}

///|
pub impl @JavaLang.IsAutoCloseable for MediaController2 with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MediaController2 with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for MediaController2 with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaController2 with @JavaLang.IsObject::{as_object}

///|
let m_media_controller2__cancel_session_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2", b"cancelSessionCommand", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Cancels the session command previously sent.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2#cancelSessionCommand(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaController2::cancel_session_command(
  self : MediaController2,
  token : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_controller2__cancel_session_command.invoke_void_obj(
    self.0,
    token.as_object().as_jobject(),
  )
}

///|
pub fn MediaController2::cancel_session_command_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2", b"close", b"()V", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2#close()>
pub fn MediaController2::close(
  self : MediaController2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  m_media_controller2__close.invoke_void_0(self.0)
}

///|
pub fn MediaController2::close_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2__connected_token : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2", b"getConnectedToken", b"()Landroid/media/Session2Token;",
  false,
)

///|
/// Returns `Session2Token` of the connected session.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2#getConnectedToken()>
pub fn MediaController2::connected_token(
  self : MediaController2,
) -> Session2Token? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_controller2__connected_token.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Session2Token::from_jobject(obj))
  }
}

///|
pub fn MediaController2::connected_token_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2__is_playback_active : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2", b"isPlaybackActive", b"()Z", false,
)

///|
/// Returns whether the session's playback is active.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2#isPlaybackActive()>
pub fn MediaController2::is_playback_active(
  self : MediaController2,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_controller2__is_playback_active.invoke_bool_0(self.0)
  value
}

///|
pub fn MediaController2::is_playback_active_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_controller2__send_session_command : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaController2", b"sendSessionCommand", b"(Landroid/media/Session2Command;Landroid/os/Bundle;)Ljava/lang/Object;",
  false,
)

///|
/// Sends a session command to the session
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaController2#sendSessionCommand(android.media.Session2Command,%20android.os.Bundle)>
pub fn[T0 : IsSession2Command, T1 : @AndroidOs.IsBundle] MediaController2::send_session_command(
  self : MediaController2,
  command : T0,
  args_ : T1?,
) -> @JavaLang.Object raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held1 = match args_ {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_bundle().as_jobject()
  }
  let value = m_media_controller2__send_session_command.invoke_obj_obj_obj(
    self.0,
    command.as_session2command().as_jobject(),
    held1,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Object::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Object::from_jobject(obj)
  }
}

///|
pub fn MediaController2::send_session_command_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaController2::cast(
  obj : T,
) -> MediaController2? {
  @JniRuntime.cast(obj.as_jobject())
}
