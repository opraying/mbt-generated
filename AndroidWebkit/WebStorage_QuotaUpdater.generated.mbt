///|
/// Encapsulates a callback function which is used to provide a new quota for a JavaScript storage API.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage.QuotaUpdater>
/// java: android.webkit.WebStorage$QuotaUpdater
pub struct WebStorage_QuotaUpdater(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebStorage_QuotaUpdater with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebStorage_QuotaUpdater with fn from_jobject(
  obj,
) {
  WebStorage_QuotaUpdater(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebStorage_QuotaUpdater with fn static_class_name() {
  Some(b"android/webkit/WebStorage$QuotaUpdater")
}

///|
pub impl Eq for WebStorage_QuotaUpdater with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebStorage_QuotaUpdater with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebStorage_QuotaUpdater with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebStorage_QuotaUpdater with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebStorage_QuotaUpdater with Eq::{equal, not_equal}

///|
pub extend WebStorage_QuotaUpdater with Hash::{hash_combine, hash}

///|
pub extend WebStorage_QuotaUpdater with Show::{output, to_string}

///|
pub impl @debug.Debug for WebStorage_QuotaUpdater with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebStorage_QuotaUpdater",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebStorage_QuotaUpdater with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebStorage_QuotaUpdater {
  fn as_web_storage_quota_updater(Self) -> WebStorage_QuotaUpdater
}

///|
pub impl IsWebStorage_QuotaUpdater for WebStorage_QuotaUpdater with fn as_web_storage_quota_updater(
  self,
) {
  self
}

///|
pub extend WebStorage_QuotaUpdater with IsWebStorage_QuotaUpdater::{
  as_web_storage_quota_updater,
}

///|
pub impl @JavaLang.IsObject for WebStorage_QuotaUpdater with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebStorage_QuotaUpdater with @JavaLang.IsObject::{as_object}

///|
let m_web_storage_quota_updater__update_quota : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage$QuotaUpdater", b"updateQuota", b"(J)V", false,
)

///|
/// Provides a new quota, specified in bytes.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage.QuotaUpdater#updateQuota(long)>
pub fn WebStorage_QuotaUpdater::update_quota(
  self : WebStorage_QuotaUpdater,
  new_quota : Int64,
) -> Unit {
  m_web_storage_quota_updater__update_quota.invoke_void_i64(self.0, new_quota)
}

///|
pub fn[T : @JniRuntime.JavaObject] WebStorage_QuotaUpdater::cast(
  obj : T,
) -> WebStorage_QuotaUpdater? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.webkit.WebStorage$QuotaUpdater.updateQuota`.
pub fn WebStorage_QuotaUpdater::implement(
  update_quota : (Int64) -> Unit raise?,
) -> WebStorage_QuotaUpdater raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/webkit/WebStorage$QuotaUpdater"],
    (__sig, __args) => {
      if __sig == "updateQuota(J)V" && __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_long(__args[0])
        update_quota(__a0)
        None
      } else {
        None
      }
    },
  )
  WebStorage_QuotaUpdater::from_jobject(__proxy)
}
