///|
/// File-based cache of established SSL sessions.
/// Docs: <https://developer.android.com/reference/android/net/SSLSessionCache>
/// java: android.net.SSLSessionCache
pub struct SSLSessionCache(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SSLSessionCache with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SSLSessionCache with fn from_jobject(obj) {
  SSLSessionCache(obj)
}

///|
pub impl @JniRuntime.JavaObject for SSLSessionCache with fn static_class_name() {
  Some(b"android/net/SSLSessionCache")
}

///|
pub impl Eq for SSLSessionCache with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SSLSessionCache with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SSLSessionCache with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SSLSessionCache with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SSLSessionCache with Eq::{equal, not_equal}

///|
pub extend SSLSessionCache with Hash::{hash_combine, hash}

///|
pub extend SSLSessionCache with Show::{output, to_string}

///|
pub impl @debug.Debug for SSLSessionCache with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SSLSessionCache",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SSLSessionCache with @debug.Debug::{to_repr}

///|
pub(open) trait IsSSLSessionCache {
  fn as_ssl_session_cache(Self) -> SSLSessionCache
}

///|
pub impl IsSSLSessionCache for SSLSessionCache with fn as_ssl_session_cache(
  self,
) {
  self
}

///|
pub extend SSLSessionCache with IsSSLSessionCache::{as_ssl_session_cache}

///|
pub impl @JavaLang.IsObject for SSLSessionCache with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SSLSessionCache with @JavaLang.IsObject::{as_object}

///|
let m_ssl_session_cache__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLSessionCache", b"<init>", b"(Landroid/content/Context;)V", false,
)

///|
/// Create a session cache at the default location for this app.
/// Docs: <https://developer.android.com/reference/android/net/SSLSessionCache#SSLSessionCache(android.content.Context)>
pub fn SSLSessionCache::new(context : @JniRuntime.JObject) -> SSLSessionCache {
  let made = m_ssl_session_cache__new.invoke_new_obj(context.as_jobject())
  match made {
    Some(obj) => SSLSessionCache::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SSLSessionCache::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_ssl_session_cache__new_file : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/net/SSLSessionCache", b"<init>", b"(Ljava/io/File;)V", false,
)

///|
/// Create a session cache using the specified directory.
/// Docs: <https://developer.android.com/reference/android/net/SSLSessionCache#SSLSessionCache(java.io.File)>
pub fn[T : @JavaIo.IsFile] SSLSessionCache::new_file(
  dir : T,
) -> SSLSessionCache raise @JniRuntime.JniError {
  let made = m_ssl_session_cache__new_file.invoke_new_obj(
    dir.as_file().as_jobject(),
  )
  match made {
    Some(obj) => SSLSessionCache::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SSLSessionCache::cast(
  obj : T,
) -> SSLSessionCache? {
  @JniRuntime.cast(obj.as_jobject())
}
