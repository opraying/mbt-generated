///|
/// Compatibility class for `android.webkit.WebStorage` that introduces new methods to completely clear data.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebStorageCompat>
/// java: androidx.webkit.WebStorageCompat
pub struct WebStorageCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WebStorageCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WebStorageCompat with fn from_jobject(obj) {
  WebStorageCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for WebStorageCompat with fn static_class_name() {
  Some(b"androidx/webkit/WebStorageCompat")
}

///|
pub impl Eq for WebStorageCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WebStorageCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WebStorageCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebStorageCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebStorageCompat with Eq::{equal, not_equal}

///|
pub extend WebStorageCompat with Hash::{hash_combine, hash}

///|
pub extend WebStorageCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for WebStorageCompat with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WebStorageCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebStorageCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebStorageCompat {
  fn as_web_storage_compat(Self) -> WebStorageCompat
}

///|
pub impl IsWebStorageCompat for WebStorageCompat with fn as_web_storage_compat(
  self,
) {
  self
}

///|
pub extend WebStorageCompat with IsWebStorageCompat::{as_web_storage_compat}

///|
pub impl @JavaLang.IsObject for WebStorageCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebStorageCompat with @JavaLang.IsObject::{as_object}

///|
let m_web_storage_compat__delete_browsing_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebStorageCompat", b"deleteBrowsingData", b"(Landroid/webkit/WebStorage;Ljava/lang/Runnable;)V",
  true,
)

///|
/// Delete all data stored by websites in the given WebStorage instance.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebStorageCompat#deleteBrowsingData(android.webkit.WebStorage,%20java.lang.Runnable)>
pub fn[T0 : @AndroidWebkit.IsWebStorage, T1 : @JavaLang.IsRunnable] WebStorageCompat::delete_browsing_data(
  instance : T0,
  done_callback : T1,
) -> Unit {
  let args = m_web_storage_compat__delete_browsing_data.borrow_args(2)
  let held0 = instance.as_web_storage().as_jobject()
  args.set_obj(0, held0)
  let held1 = done_callback.as_runnable().as_jobject()
  args.set_obj(1, held1)
  m_web_storage_compat__delete_browsing_data.invoke_static_void(args)
  m_web_storage_compat__delete_browsing_data.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
}

///|
let m_web_storage_compat__delete_browsing_data_executor_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebStorageCompat", b"deleteBrowsingData", b"(Landroid/webkit/WebStorage;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)V",
  true,
)

///|
/// Delete all data stored by websites in the given WebStorage instance.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebStorageCompat#deleteBrowsingData(android.webkit.WebStorage,%20java.util.concurrent.Executor,%20java.lang.Runnable)>
pub fn[
  T0 : @AndroidWebkit.IsWebStorage,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : @JavaLang.IsRunnable,
] WebStorageCompat::delete_browsing_data_executor_runnable(
  instance : T0,
  executor : T1,
  done_callback : T2,
) -> Unit {
  let args = m_web_storage_compat__delete_browsing_data_executor_runnable.borrow_args(
    3,
  )
  let held0 = instance.as_web_storage().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = done_callback.as_runnable().as_jobject()
  args.set_obj(2, held2)
  m_web_storage_compat__delete_browsing_data_executor_runnable.invoke_static_void(
    args,
  )
  m_web_storage_compat__delete_browsing_data_executor_runnable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
let m_web_storage_compat__delete_browsing_data_for_site : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebStorageCompat", b"deleteBrowsingDataForSite", b"(Landroid/webkit/WebStorage;Ljava/lang/String;Ljava/lang/Runnable;)Ljava/lang/String;",
  true,
)

///|
/// Delete data stored by web storage APIs for the specified domain in the given WebStorage instance.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebStorageCompat#deleteBrowsingDataForSite(android.webkit.WebStorage,%20java.lang.String,%20java.lang.Runnable)>
pub fn[T0 : @AndroidWebkit.IsWebStorage, T2 : @JavaLang.IsRunnable] WebStorageCompat::delete_browsing_data_for_site(
  instance : T0,
  site : String,
  done_callback : T2,
) -> String? {
  let args = m_web_storage_compat__delete_browsing_data_for_site.borrow_args(3)
  let held0 = instance.as_web_storage().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, site)
  let held2 = done_callback.as_runnable().as_jobject()
  args.set_obj(2, held2)
  let value = m_web_storage_compat__delete_browsing_data_for_site.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_web_storage_compat__delete_browsing_data_for_site.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_web_storage_compat__delete_browsing_data_for_site_executor_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebStorageCompat", b"deleteBrowsingDataForSite", b"(Landroid/webkit/WebStorage;Ljava/lang/String;Ljava/util/concurrent/Executor;Ljava/lang/Runnable;)Ljava/lang/String;",
  true,
)

///|
/// Delete data stored by web storage APIs for the specified domain in the given WebStorage instance.
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebStorageCompat#deleteBrowsingDataForSite(android.webkit.WebStorage,%20java.lang.String,%20java.util.concurrent.Executor,%20java.lang.Runnable)>
pub fn[
  T0 : @AndroidWebkit.IsWebStorage,
  T2 : @JavaUtilConcurrent.IsExecutor,
  T3 : @JavaLang.IsRunnable,
] WebStorageCompat::delete_browsing_data_for_site_executor_runnable(
  instance : T0,
  site : String,
  executor : T2,
  done_callback : T3,
) -> String? {
  let args = m_web_storage_compat__delete_browsing_data_for_site_executor_runnable.borrow_args(
    4,
  )
  let held0 = instance.as_web_storage().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, site)
  let held2 = executor.as_executor().as_jobject()
  args.set_obj(2, held2)
  let held3 = done_callback.as_runnable().as_jobject()
  args.set_obj(3, held3)
  let value = m_web_storage_compat__delete_browsing_data_for_site_executor_runnable.invoke_static_string(
    args,
  )
  args.drop_locals()
  m_web_storage_compat__delete_browsing_data_for_site_executor_runnable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  @JniRuntime.keepalive(held3)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] WebStorageCompat::cast(
  obj : T,
) -> WebStorageCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
