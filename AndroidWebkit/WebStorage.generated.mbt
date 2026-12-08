///|
/// This class is used to manage the JavaScript storage APIs provided by the `WebView`.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage>
/// java: android.webkit.WebStorage
pub struct WebStorage(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebStorage with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebStorage with fn from_jobject(obj) {
  WebStorage(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebStorage with fn static_class_name() {
  Some(b"android/webkit/WebStorage")
}

///|
pub impl Eq for WebStorage with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebStorage with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebStorage with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebStorage with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebStorage with Eq::{equal, not_equal}

///|
pub extend WebStorage with Hash::{hash_combine, hash}

///|
pub extend WebStorage with Show::{output, to_string}

///|
pub impl @debug.Debug for WebStorage with fn to_repr(self) {
  @debug.Repr::opaque_("WebStorage", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WebStorage with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebStorage {
  fn as_web_storage(Self) -> WebStorage
}

///|
pub impl IsWebStorage for WebStorage with fn as_web_storage(self) {
  self
}

///|
pub extend WebStorage with IsWebStorage::{as_web_storage}

///|
pub impl @JavaLang.IsObject for WebStorage with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebStorage with @JavaLang.IsObject::{as_object}

///|
let m_web_storage__delete_all_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage", b"deleteAllData", b"()V", false,
)

///|
/// Clears all storage currently being used by the JavaScript storage APIs.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage#deleteAllData()>
pub fn WebStorage::delete_all_data(self : WebStorage) -> Unit {
  m_web_storage__delete_all_data.invoke_void_0(self.0)
}

///|
let m_web_storage__delete_origin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage", b"deleteOrigin", b"(Ljava/lang/String;)V", false,
)

///|
/// Clears the storage currently being used by the Web SQL Database APIs by the given origin.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage#deleteOrigin(java.lang.String)>
pub fn WebStorage::delete_origin(self : WebStorage, origin : String) -> Unit {
  let args = m_web_storage__delete_origin.borrow_args(1)
  args.set_string(0, origin)
  m_web_storage__delete_origin.invoke_void(self.0, args)
  args.drop_locals()
  m_web_storage__delete_origin.release_args()
}

///|
let m_web_storage__get_origins : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage", b"getOrigins", b"(Landroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Gets the origins currently using the Web SQL Database APIs.
/// signature: (Landroid/webkit/ValueCallback<Ljava/util/Map;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage#getOrigins(android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] WebStorage::get_origins(
  self : WebStorage,
  callback : T,
) -> Unit {
  m_web_storage__get_origins.invoke_void_obj(
    self.0,
    callback.as_value_callback().as_jobject(),
  )
}

///|
let m_web_storage__get_quota_for_origin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage", b"getQuotaForOrigin", b"(Ljava/lang/String;Landroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Gets the storage quota for the Web SQL Database API for the given origin.
/// signature: (Ljava/lang/String;Landroid/webkit/ValueCallback<Ljava/lang/Long;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage#getQuotaForOrigin(java.lang.String,%20android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] WebStorage::get_quota_for_origin(
  self : WebStorage,
  origin : String,
  callback : T,
) -> Unit {
  let args = m_web_storage__get_quota_for_origin.borrow_args(2)
  args.set_string(0, origin)
  let held1 = callback.as_value_callback().as_jobject()
  args.set_obj(1, held1)
  m_web_storage__get_quota_for_origin.invoke_void(self.0, args)
  args.drop_locals()
  m_web_storage__get_quota_for_origin.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_web_storage__get_usage_for_origin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage", b"getUsageForOrigin", b"(Ljava/lang/String;Landroid/webkit/ValueCallback;)V",
  false,
)

///|
/// Gets the amount of storage currently being used by the Web SQL Database APIs by the given origin.
/// signature: (Ljava/lang/String;Landroid/webkit/ValueCallback<Ljava/lang/Long;>;)V
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage#getUsageForOrigin(java.lang.String,%20android.webkit.ValueCallback)>
pub fn[T : IsValueCallback] WebStorage::get_usage_for_origin(
  self : WebStorage,
  origin : String,
  callback : T,
) -> Unit {
  let args = m_web_storage__get_usage_for_origin.borrow_args(2)
  args.set_string(0, origin)
  let held1 = callback.as_value_callback().as_jobject()
  args.set_obj(1, held1)
  m_web_storage__get_usage_for_origin.invoke_void(self.0, args)
  args.drop_locals()
  m_web_storage__get_usage_for_origin.release_args()
  @JniRuntime.keepalive(held1)
}

///|
let m_web_storage__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage", b"getInstance", b"()Landroid/webkit/WebStorage;",
  true,
)

///|
/// Gets the singleton instance of this class.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage#getInstance()>
pub fn WebStorage::instance() -> WebStorage? {
  let value = m_web_storage__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(WebStorage::from_jobject(obj))
  }
}

///|
let m_web_storage__set_quota_for_origin : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/WebStorage", b"setQuotaForOrigin", b"(Ljava/lang/String;J)V",
  false,
)

///|
/// Sets the storage quota for the Web SQL Database API for the given origin.
/// Docs: <https://developer.android.com/reference/android/webkit/WebStorage#setQuotaForOrigin(java.lang.String,%20long)>
pub fn WebStorage::set_quota_for_origin(
  self : WebStorage,
  origin : String,
  quota : Int64,
) -> Unit {
  let args = m_web_storage__set_quota_for_origin.borrow_args(2)
  args.set_string(0, origin)
  args.set_i64(1, quota)
  m_web_storage__set_quota_for_origin.invoke_void(self.0, args)
  args.drop_locals()
  m_web_storage__set_quota_for_origin.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] WebStorage::cast(obj : T) -> WebStorage? {
  @JniRuntime.cast(obj.as_jobject())
}
