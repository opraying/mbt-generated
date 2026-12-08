///|
/// Class for an open session with the CA system.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.Session>
/// java: android.media.MediaCas$Session
pub struct MediaCas_Session(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MediaCas_Session with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MediaCas_Session with fn from_jobject(obj) {
  MediaCas_Session(obj)
}

///|
pub impl @JniRuntime.JavaObject for MediaCas_Session with fn static_class_name() {
  Some(b"android/media/MediaCas$Session")
}

///|
pub impl Eq for MediaCas_Session with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MediaCas_Session with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MediaCas_Session with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MediaCas_Session with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MediaCas_Session with Eq::{equal, not_equal}

///|
pub extend MediaCas_Session with Hash::{hash_combine, hash}

///|
pub extend MediaCas_Session with Show::{output, to_string}

///|
pub impl @debug.Debug for MediaCas_Session with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MediaCas_Session",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MediaCas_Session with @debug.Debug::{to_repr}

///|
pub(open) trait IsMediaCas_Session {
  fn as_media_cas_session(Self) -> MediaCas_Session
}

///|
pub impl IsMediaCas_Session for MediaCas_Session with fn as_media_cas_session(
  self,
) {
  self
}

///|
pub extend MediaCas_Session with IsMediaCas_Session::{as_media_cas_session}

///|
pub impl @JavaLang.IsAutoCloseable for MediaCas_Session with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MediaCas_Session with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for MediaCas_Session with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MediaCas_Session with @JavaLang.IsObject::{as_object}

///|
let m_media_cas_session__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$Session", b"close", b"()V", false,
)

///|
/// Close the session.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.Session#close()>
pub fn MediaCas_Session::close(self : MediaCas_Session) -> Unit {
  m_media_cas_session__close.invoke_void_0(self.0)
}

///|
let m_media_cas_session__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$Session", b"equals", b"(Ljava/lang/Object;)Z", false,
)

///|
/// Query if an object equal current Session object.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.Session#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] MediaCas_Session::equals(
  self : MediaCas_Session,
  obj : T,
) -> Bool {
  let value = m_media_cas_session__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_media_cas_session__process_ecm : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$Session", b"processEcm", b"([B)V", false,
)

///|
/// Send a received ECM packet to the specified session of the CA system.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.Session#processEcm(byte[])>
pub fn MediaCas_Session::process_ecm(
  self : MediaCas_Session,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_media_cas_session__process_ecm.invoke_void_obj(self.0, data.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_media_cas_session__process_ecm_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$Session", b"processEcm", b"([BII)V", false,
)

///|
/// Send a received ECM packet to the specified session of the CA system.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.Session#processEcm(byte[],%20int,%20int)>
pub fn MediaCas_Session::process_ecm_int_int(
  self : MediaCas_Session,
  data : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_media_cas_session__process_ecm_int_int.invoke_void_obj_i32_i32(
    self.0,
    data.as_jobject(),
    offset,
    length,
  )
  @JniRuntime.check_jni()
}

///|
let m_media_cas_session__send_session_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$Session", b"sendSessionEvent", b"(II[B)V", false,
)

///|
/// Send a session event to a CA system.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.Session#sendSessionEvent(int,%20int,%20byte[])>
pub fn MediaCas_Session::send_session_event(
  self : MediaCas_Session,
  event : Int32,
  arg : Int32,
  data : @JniRuntime.JByteArray?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_media_cas_session__send_session_event.borrow_args(3)
  args.set_i32(0, event)
  args.set_i32(1, arg)
  let held2 = match data {
    None => @JniRuntime.null_object()
    Some(arr) => arr.as_jobject()
  }
  args.set_obj(2, held2)
  m_media_cas_session__send_session_event.invoke_void(self.0, args)
  m_media_cas_session__send_session_event.release_args()
  @JniRuntime.keepalive(held2)
  @JniRuntime.check_jni()
}

///|
pub fn MediaCas_Session::send_session_event_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_media_cas_session__session_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$Session", b"getSessionId", b"()[B", false,
)

///|
/// Get Session Id.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.Session#getSessionId()>
pub fn MediaCas_Session::session_id(
  self : MediaCas_Session,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let value = m_media_cas_session__session_id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn MediaCas_Session::session_id_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_media_cas_session__set_private_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/media/MediaCas$Session", b"setPrivateData", b"([B)V", false,
)

///|
/// Set the private data for a session.
/// Docs: <https://developer.android.com/reference/android/media/MediaCas.Session#setPrivateData(byte[])>
pub fn MediaCas_Session::set_private_data(
  self : MediaCas_Session,
  data : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_media_cas_session__set_private_data.invoke_void_obj(
    self.0,
    data.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] MediaCas_Session::cast(
  obj : T,
) -> MediaCas_Session? {
  @JniRuntime.cast(obj.as_jobject())
}
