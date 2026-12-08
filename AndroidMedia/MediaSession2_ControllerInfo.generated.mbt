///|
/// This API is not generally intended for third party application developers.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.ControllerInfo>
/// java: android.media.MediaSession2$ControllerInfo
pub struct MediaSession2_ControllerInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSession2_ControllerInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSession2_ControllerInfo with fn from_jobject(
  obj,
) {
  MediaSession2_ControllerInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSession2_ControllerInfo with fn static_class_name() {
  Some(b"android/media/MediaSession2$ControllerInfo")
}

///|
pub impl Eq for MediaSession2_ControllerInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSession2_ControllerInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSession2_ControllerInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSession2_ControllerInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSession2_ControllerInfo with Eq::{equal, not_equal}

///|
pub extend MediaSession2_ControllerInfo with Hash::{hash_combine, hash}

///|
pub extend MediaSession2_ControllerInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSession2_ControllerInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaSession2_ControllerInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSession2_ControllerInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSession2_ControllerInfo {
  fn as_media_session2_controller_info(Self) -> MediaSession2_ControllerInfo
}

///|
pub impl IsMediaSession2_ControllerInfo for MediaSession2_ControllerInfo with fn as_media_session2_controller_info(
  self,
) {
  self
}

///|
pub extend MediaSession2_ControllerInfo with IsMediaSession2_ControllerInfo::{
  as_media_session2_controller_info,
}

///|
pub impl @JavaLang.IsObject for MediaSession2_ControllerInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSession2_ControllerInfo with @JavaLang.IsObject::{as_object}

///|
let m_media_session2_controller_info__connection_hints : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$ControllerInfo", b"getConnectionHints", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.ControllerInfo#getConnectionHints()>
pub fn MediaSession2_ControllerInfo::connection_hints(
  self : MediaSession2_ControllerInfo,
) -> @AndroidOs.Bundle raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2_controller_info__connection_hints.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
pub fn MediaSession2_ControllerInfo::connection_hints_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_controller_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$ControllerInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.ControllerInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaSession2_ControllerInfo::equals(
  self : MediaSession2_ControllerInfo,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_media_session2_controller_info__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn MediaSession2_ControllerInfo::equals_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_controller_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$ControllerInfo", b"hashCode", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.ControllerInfo#hashCode()>
pub fn MediaSession2_ControllerInfo::hash_code(
  self : MediaSession2_ControllerInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2_controller_info__hash_code.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaSession2_ControllerInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_controller_info__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$ControllerInfo", b"getPackageName", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.ControllerInfo#getPackageName()>
pub fn MediaSession2_ControllerInfo::package_name(
  self : MediaSession2_ControllerInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2_controller_info__package_name.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaSession2_ControllerInfo::package_name_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_controller_info__remote_user_info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$ControllerInfo", b"getRemoteUserInfo", b"()Landroid/media/session/MediaSessionManager$RemoteUserInfo;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.ControllerInfo#getRemoteUserInfo()>
pub fn MediaSession2_ControllerInfo::remote_user_info(
  self : MediaSession2_ControllerInfo,
) -> @AndroidMediaSession.MediaSessionManager_RemoteUserInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2_controller_info__remote_user_info.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidMediaSession.MediaSessionManager_RemoteUserInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidMediaSession.MediaSessionManager_RemoteUserInfo::from_jobject(obj)
  }
}

///|
pub fn MediaSession2_ControllerInfo::remote_user_info_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_controller_info__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$ControllerInfo", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.ControllerInfo#toString()>
pub fn MediaSession2_ControllerInfo::to_string_(
  self : MediaSession2_ControllerInfo,
) -> String raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2_controller_info__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn MediaSession2_ControllerInfo::to_string__available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_session2_controller_info__uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaSession2$ControllerInfo", b"getUid", b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaSession2.ControllerInfo#getUid()>
pub fn MediaSession2_ControllerInfo::uid(
  self : MediaSession2_ControllerInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_media_session2_controller_info__uid.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaSession2_ControllerInfo::uid_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSession2_ControllerInfo::cast(
  obj : T,
) -> MediaSession2_ControllerInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
