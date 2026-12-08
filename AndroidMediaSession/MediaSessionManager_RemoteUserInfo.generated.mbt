///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.RemoteUserInfo>
/// java: android.media.session.MediaSessionManager$RemoteUserInfo
pub struct MediaSessionManager_RemoteUserInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_RemoteUserInfo with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_RemoteUserInfo with fn from_jobject(
  obj,
) {
  MediaSessionManager_RemoteUserInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaSessionManager_RemoteUserInfo with fn static_class_name() {
  Some(b"android/media/session/MediaSessionManager$RemoteUserInfo")
}

///|
pub impl Eq for MediaSessionManager_RemoteUserInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaSessionManager_RemoteUserInfo with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaSessionManager_RemoteUserInfo with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaSessionManager_RemoteUserInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaSessionManager_RemoteUserInfo with Eq::{equal, not_equal}

///|
pub extend MediaSessionManager_RemoteUserInfo with Hash::{hash_combine, hash}

///|
pub extend MediaSessionManager_RemoteUserInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaSessionManager_RemoteUserInfo with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "MediaSessionManager_RemoteUserInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaSessionManager_RemoteUserInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaSessionManager_RemoteUserInfo {
  fn as_media_session_manager_remote_user_info(Self) -> MediaSessionManager_RemoteUserInfo
}

///|
pub impl IsMediaSessionManager_RemoteUserInfo for MediaSessionManager_RemoteUserInfo with fn as_media_session_manager_remote_user_info(
  self,
) {
  self
}

///|
pub extend MediaSessionManager_RemoteUserInfo with IsMediaSessionManager_RemoteUserInfo::{
  as_media_session_manager_remote_user_info,
}

///|
pub impl @JavaLang.IsObject for MediaSessionManager_RemoteUserInfo with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaSessionManager_RemoteUserInfo with @JavaLang.IsObject::{
  as_object,
}

///|
let m_media_session_manager_remote_user_info__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager$RemoteUserInfo", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.RemoteUserInfo#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaSessionManager_RemoteUserInfo::equals(
  self : MediaSessionManager_RemoteUserInfo,
  obj : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let held0 = match obj {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_media_session_manager_remote_user_info__equals.invoke_bool_obj(
    self.0,
    held0,
  )
  value
}

///|
pub fn MediaSessionManager_RemoteUserInfo::equals_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_session_manager_remote_user_info__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager$RemoteUserInfo", b"hashCode", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.RemoteUserInfo#hashCode()>
pub fn MediaSessionManager_RemoteUserInfo::hash_code(
  self : MediaSessionManager_RemoteUserInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_session_manager_remote_user_info__hash_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn MediaSessionManager_RemoteUserInfo::hash_code_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_session_manager_remote_user_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager$RemoteUserInfo", b"<init>", b"(Ljava/lang/String;II)V",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.RemoteUserInfo#RemoteUserInfo(java.lang.String,%20int,%20int)>
pub fn MediaSessionManager_RemoteUserInfo::new(
  package_name : String,
  pid : Int32,
  uid : Int32,
) -> MediaSessionManager_RemoteUserInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let args = m_media_session_manager_remote_user_info__new.borrow_args(3)
  args.set_string(0, package_name)
  args.set_i32(1, pid)
  args.set_i32(2, uid)
  let made = m_media_session_manager_remote_user_info__new.invoke_new(args)
  args.drop_locals()
  m_media_session_manager_remote_user_info__new.release_args()
  match made {
    Some(obj) => MediaSessionManager_RemoteUserInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MediaSessionManager_RemoteUserInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn MediaSessionManager_RemoteUserInfo::new_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_session_manager_remote_user_info__package_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager$RemoteUserInfo", b"getPackageName",
  b"()Ljava/lang/String;", false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.RemoteUserInfo#getPackageName()>
pub fn MediaSessionManager_RemoteUserInfo::package_name(
  self : MediaSessionManager_RemoteUserInfo,
) -> String? raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_session_manager_remote_user_info__package_name.invoke_string_0(
    self.0,
  )
  value
}

///|
pub fn MediaSessionManager_RemoteUserInfo::package_name_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_session_manager_remote_user_info__pid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager$RemoteUserInfo", b"getPid", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.RemoteUserInfo#getPid()>
pub fn MediaSessionManager_RemoteUserInfo::pid(
  self : MediaSessionManager_RemoteUserInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_session_manager_remote_user_info__pid.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaSessionManager_RemoteUserInfo::pid_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
let m_media_session_manager_remote_user_info__uid : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/session/MediaSessionManager$RemoteUserInfo", b"getUid", b"()I",
  false,
)

///|
/// Since: Android 28 (API 28) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/session/MediaSessionManager.RemoteUserInfo#getUid()>
pub fn MediaSessionManager_RemoteUserInfo::uid(
  self : MediaSessionManager_RemoteUserInfo,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(28)
  let value = m_media_session_manager_remote_user_info__uid.invoke_i32_0(self.0)
  value
}

///|
pub fn MediaSessionManager_RemoteUserInfo::uid_available() -> Bool {
  @JniRuntime.api_available(28)
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaSessionManager_RemoteUserInfo::cast(
  obj : T,
) -> MediaSessionManager_RemoteUserInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
