///|
/// Callback an app can `#setOnOpNotedCallback set` to monitor the app-ops the system has tracked for it.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpNotedCallback>
/// java: android.app.AppOpsManager$OnOpNotedCallback
pub struct AppOpsManager_OnOpNotedCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AppOpsManager_OnOpNotedCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AppOpsManager_OnOpNotedCallback with fn from_jobject(
  obj,
) {
  AppOpsManager_OnOpNotedCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for AppOpsManager_OnOpNotedCallback with fn static_class_name() {
  Some(b"android/app/AppOpsManager$OnOpNotedCallback")
}

///|
pub impl Eq for AppOpsManager_OnOpNotedCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AppOpsManager_OnOpNotedCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AppOpsManager_OnOpNotedCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AppOpsManager_OnOpNotedCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AppOpsManager_OnOpNotedCallback with Eq::{equal, not_equal}

///|
pub extend AppOpsManager_OnOpNotedCallback with Hash::{hash_combine, hash}

///|
pub extend AppOpsManager_OnOpNotedCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for AppOpsManager_OnOpNotedCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AppOpsManager_OnOpNotedCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AppOpsManager_OnOpNotedCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsAppOpsManager_OnOpNotedCallback {
  fn as_app_ops_manager_on_op_noted_callback(Self) -> AppOpsManager_OnOpNotedCallback
}

///|
pub impl IsAppOpsManager_OnOpNotedCallback for AppOpsManager_OnOpNotedCallback with fn as_app_ops_manager_on_op_noted_callback(
  self,
) {
  self
}

///|
pub extend AppOpsManager_OnOpNotedCallback with IsAppOpsManager_OnOpNotedCallback::{
  as_app_ops_manager_on_op_noted_callback,
}

///|
pub impl @JavaLang.IsObject for AppOpsManager_OnOpNotedCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AppOpsManager_OnOpNotedCallback with @JavaLang.IsObject::{as_object}

///|
let m_app_ops_manager_on_op_noted_callback__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager$OnOpNotedCallback", b"<init>", b"()V", false,
)

///|
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpNotedCallback#OnOpNotedCallback()>
pub fn AppOpsManager_OnOpNotedCallback::new() -> AppOpsManager_OnOpNotedCallback raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  let made = m_app_ops_manager_on_op_noted_callback__new.invoke_new_0()
  match made {
    Some(obj) => AppOpsManager_OnOpNotedCallback::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      AppOpsManager_OnOpNotedCallback::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn AppOpsManager_OnOpNotedCallback::new_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager_on_op_noted_callback__on_async_noted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager$OnOpNotedCallback", b"onAsyncNoted", b"(Landroid/app/AsyncNotedAppOp;)V",
  false,
)

///|
/// Called when an app-op was noted for this package which cannot be delivered via the other two mechanisms.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpNotedCallback#onAsyncNoted(android.app.AsyncNotedAppOp)>
pub fn[T : IsAsyncNotedAppOp] AppOpsManager_OnOpNotedCallback::on_async_noted(
  self : AppOpsManager_OnOpNotedCallback,
  async_op : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_app_ops_manager_on_op_noted_callback__on_async_noted.invoke_void_obj(
    self.0,
    async_op.as_async_noted_app_op().as_jobject(),
  )
}

///|
pub fn AppOpsManager_OnOpNotedCallback::on_async_noted_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager_on_op_noted_callback__on_noted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager$OnOpNotedCallback", b"onNoted", b"(Landroid/app/SyncNotedAppOp;)V",
  false,
)

///|
/// Called when an app-op was `#noteOp noted` for this package inside of a synchronous API call, i.e.
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpNotedCallback#onNoted(android.app.SyncNotedAppOp)>
pub fn[T : IsSyncNotedAppOp] AppOpsManager_OnOpNotedCallback::on_noted(
  self : AppOpsManager_OnOpNotedCallback,
  op : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_app_ops_manager_on_op_noted_callback__on_noted.invoke_void_obj(
    self.0,
    op.as_sync_noted_app_op().as_jobject(),
  )
}

///|
pub fn AppOpsManager_OnOpNotedCallback::on_noted_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
let m_app_ops_manager_on_op_noted_callback__on_self_noted : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/AppOpsManager$OnOpNotedCallback", b"onSelfNoted", b"(Landroid/app/SyncNotedAppOp;)V",
  false,
)

///|
/// Called when this app noted an app-op for its own package,
/// Since: Android 30 (API 30) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/app/AppOpsManager.OnOpNotedCallback#onSelfNoted(android.app.SyncNotedAppOp)>
pub fn[T : IsSyncNotedAppOp] AppOpsManager_OnOpNotedCallback::on_self_noted(
  self : AppOpsManager_OnOpNotedCallback,
  op : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(30)
  m_app_ops_manager_on_op_noted_callback__on_self_noted.invoke_void_obj(
    self.0,
    op.as_sync_noted_app_op().as_jobject(),
  )
}

///|
pub fn AppOpsManager_OnOpNotedCallback::on_self_noted_available() -> Bool {
  @JniRuntime.api_available(30)
}

///|
pub fn[T : @JniRuntime.JavaObject] AppOpsManager_OnOpNotedCallback::cast(
  obj : T,
) -> AppOpsManager_OnOpNotedCallback? {
  @JniRuntime.cast(obj.as_jobject())
}
