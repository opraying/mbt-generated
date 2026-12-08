///|
/// The CookieSyncManager is used to synchronize the browser cookie store between RAM and permanent storage.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieSyncManager>
/// java: android.webkit.CookieSyncManager
pub struct CookieSyncManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CookieSyncManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CookieSyncManager with fn from_jobject(obj) {
  CookieSyncManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for CookieSyncManager with fn static_class_name() {
  Some(b"android/webkit/CookieSyncManager")
}

///|
pub impl Eq for CookieSyncManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CookieSyncManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CookieSyncManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CookieSyncManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CookieSyncManager with Eq::{equal, not_equal}

///|
pub extend CookieSyncManager with Hash::{hash_combine, hash}

///|
pub extend CookieSyncManager with Show::{output, to_string}

///|
pub impl @debug.Debug for CookieSyncManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CookieSyncManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CookieSyncManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsCookieSyncManager {
  fn as_cookie_sync_manager(Self) -> CookieSyncManager
}

///|
pub impl IsCookieSyncManager for CookieSyncManager with fn as_cookie_sync_manager(
  self,
) {
  self
}

///|
pub extend CookieSyncManager with IsCookieSyncManager::{as_cookie_sync_manager}

///|
pub impl @JavaLang.IsObject for CookieSyncManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CookieSyncManager with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsRunnable for CookieSyncManager with fn as_runnable(self) {
  @JavaLang.Runnable::from_jobject(self.0)
}

///|
pub extend CookieSyncManager with @JavaLang.IsRunnable::{as_runnable}

///|
let m_cookie_sync_manager__create_instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieSyncManager", b"createInstance", b"(Landroid/content/Context;)Landroid/webkit/CookieSyncManager;",
  true,
)

///|
/// Create a singleton CookieSyncManager within a context
/// Docs: <https://developer.android.com/reference/android/webkit/CookieSyncManager#createInstance(android.content.Context)>
pub fn[T : @AndroidContent.IsContext] CookieSyncManager::create_instance(
  context : T,
) -> CookieSyncManager? {
  let value = m_cookie_sync_manager__create_instance.invoke_static_obj_obj(
    context.as_context().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(CookieSyncManager::from_jobject(obj))
  }
}

///|
let m_cookie_sync_manager__instance : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieSyncManager", b"getInstance", b"()Landroid/webkit/CookieSyncManager;",
  true,
)

///|
/// Singleton access to a `CookieSyncManager`.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieSyncManager#getInstance()>
pub fn CookieSyncManager::instance() -> CookieSyncManager? {
  let value = m_cookie_sync_manager__instance.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(CookieSyncManager::from_jobject(obj))
  }
}

///|
let m_cookie_sync_manager__reset_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieSyncManager", b"resetSync", b"()V", false,
)

///|
/// resetSync() resets sync manager's timer.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieSyncManager#resetSync()>
pub fn CookieSyncManager::reset_sync(self : CookieSyncManager) -> Unit {
  m_cookie_sync_manager__reset_sync.invoke_void_0(self.0)
}

///|
let m_cookie_sync_manager__run : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieSyncManager", b"run", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/CookieSyncManager#run()>
pub fn CookieSyncManager::run(self : CookieSyncManager) -> Unit {
  m_cookie_sync_manager__run.invoke_void_0(self.0)
}

///|
let m_cookie_sync_manager__start_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieSyncManager", b"startSync", b"()V", false,
)

///|
/// startSync() requests sync manager to start sync.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieSyncManager#startSync()>
pub fn CookieSyncManager::start_sync(self : CookieSyncManager) -> Unit {
  m_cookie_sync_manager__start_sync.invoke_void_0(self.0)
}

///|
let m_cookie_sync_manager__stop_sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieSyncManager", b"stopSync", b"()V", false,
)

///|
/// stopSync() requests sync manager to stop sync.
/// Docs: <https://developer.android.com/reference/android/webkit/CookieSyncManager#stopSync()>
pub fn CookieSyncManager::stop_sync(self : CookieSyncManager) -> Unit {
  m_cookie_sync_manager__stop_sync.invoke_void_0(self.0)
}

///|
let m_cookie_sync_manager__sync : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieSyncManager", b"sync", b"()V", false,
)

///|
/// sync() forces sync manager to sync now
/// Docs: <https://developer.android.com/reference/android/webkit/CookieSyncManager#sync()>
pub fn CookieSyncManager::sync(self : CookieSyncManager) -> Unit {
  m_cookie_sync_manager__sync.invoke_void_0(self.0)
}

///|
let m_cookie_sync_manager__sync_from_ram_to_flash : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/webkit/CookieSyncManager", b"syncFromRamToFlash", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/webkit/CookieSyncManager#syncFromRamToFlash()>
pub fn CookieSyncManager::sync_from_ram_to_flash(
  self : CookieSyncManager,
) -> Unit {
  m_cookie_sync_manager__sync_from_ram_to_flash.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] CookieSyncManager::cast(
  obj : T,
) -> CookieSyncManager? {
  @JniRuntime.cast(obj.as_jobject())
}
