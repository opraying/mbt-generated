///|
/// This class encapsulates information about the amount of storage currently used by an origin for the JavaScript storage APIs.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage.Origin>
/// java: android.webkit.WebStorage$Origin
pub struct WebStorage_Origin(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebStorage_Origin with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebStorage_Origin with fn from_jobject(obj) {
  WebStorage_Origin(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebStorage_Origin with fn static_class_name() {
  Some(b"android/webkit/WebStorage$Origin")
}

///|
pub impl Eq for WebStorage_Origin with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebStorage_Origin with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebStorage_Origin with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebStorage_Origin with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebStorage_Origin with Eq::{equal, not_equal}

///|
pub extend WebStorage_Origin with Hash::{hash_combine, hash}

///|
pub extend WebStorage_Origin with Show::{output, to_string}

///|
pub impl @debug.Debug for WebStorage_Origin with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebStorage_Origin",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebStorage_Origin with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebStorage_Origin {
  fn as_web_storage_origin(Self) -> WebStorage_Origin
}

///|
pub impl IsWebStorage_Origin for WebStorage_Origin with fn as_web_storage_origin(
  self,
) {
  self
}

///|
pub extend WebStorage_Origin with IsWebStorage_Origin::{as_web_storage_origin}

///|
pub impl @JavaLang.IsObject for WebStorage_Origin with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebStorage_Origin with @JavaLang.IsObject::{as_object}

///|
let m_web_storage_origin__origin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage$Origin", b"getOrigin", b"()Ljava/lang/String;", false,
)

///|
/// Gets the string representation of this origin.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage.Origin#getOrigin()>
pub fn WebStorage_Origin::origin(self : WebStorage_Origin) -> String? {
  let value = m_web_storage_origin__origin.invoke_string_0(self.0)
  value
}

///|
let m_web_storage_origin__quota : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage$Origin", b"getQuota", b"()J", false,
)

///|
/// Gets the quota for this origin, for the Web SQL Database API, in bytes.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage.Origin#getQuota()>
pub fn WebStorage_Origin::quota(self : WebStorage_Origin) -> Int64 {
  let value = m_web_storage_origin__quota.invoke_i64_0(self.0)
  value
}

///|
let m_web_storage_origin__usage : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage$Origin", b"getUsage", b"()J", false,
)

///|
/// Gets the total amount of storage currently being used by this origin, for all JavaScript storage APIs, in bytes.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage.Origin#getUsage()>
pub fn WebStorage_Origin::usage(self : WebStorage_Origin) -> Int64 {
  let value = m_web_storage_origin__usage.invoke_i64_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebStorage_Origin::cast(
  obj : T,
) -> WebStorage_Origin? {
  @JniRuntime.cast(obj.as_jobject())
}
