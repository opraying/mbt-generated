///|
/// Class that provides a privileged API to capture and consume bugreports.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager>
/// java: android.os.BugreportManager
pub struct BugreportManager(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BugreportManager with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BugreportManager with fn from_jobject(obj) {
  BugreportManager(obj)
}

///|
pub impl @JniRuntime.JavaObject for BugreportManager with fn static_class_name() {
  Some(b"android/os/BugreportManager")
}

///|
pub impl Eq for BugreportManager with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BugreportManager with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BugreportManager with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BugreportManager with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BugreportManager with Eq::{equal, not_equal}

///|
pub extend BugreportManager with Hash::{hash_combine, hash}

///|
pub extend BugreportManager with Show::{output, to_string}

///|
pub impl @debug.Debug for BugreportManager with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BugreportManager",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BugreportManager with @debug.Debug::{to_repr}

///|
pub(open) trait IsBugreportManager {
  fn as_bugreport_manager(Self) -> BugreportManager
}

///|
pub impl IsBugreportManager for BugreportManager with fn as_bugreport_manager(
  self,
) {
  self
}

///|
pub extend BugreportManager with IsBugreportManager::{as_bugreport_manager}

///|
pub impl @JavaLang.IsObject for BugreportManager with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BugreportManager with @JavaLang.IsObject::{as_object}

///|
let m_bugreport_manager__cancel_bugreport : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BugreportManager", b"cancelBugreport", b"()V", false,
)

///|
/// Cancels the currently running bugreport.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager#cancelBugreport()>
pub fn BugreportManager::cancel_bugreport(
  self : BugreportManager,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_bugreport_manager__cancel_bugreport.invoke_void_0(self.0)
}

///|
pub fn BugreportManager::cancel_bugreport_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_bugreport_manager__start_connectivity_bugreport : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/BugreportManager", b"startConnectivityBugreport", b"(Landroid/os/ParcelFileDescriptor;Ljava/util/concurrent/Executor;Landroid/os/BugreportManager$BugreportCallback;)V",
  false,
)

///|
/// Starts a connectivity bugreport.
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/BugreportManager#startConnectivityBugreport(android.os.ParcelFileDescriptor,%20java.util.concurrent.Executor,%20android.os.BugreportManager.BugreportCallback)>
pub fn[
  T0 : IsParcelFileDescriptor,
  T1 : @JavaUtilConcurrent.IsExecutor,
  T2 : IsBugreportManager_BugreportCallback,
] BugreportManager::start_connectivity_bugreport(
  self : BugreportManager,
  bugreport_fd : T0,
  executor : T1,
  callback : T2,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_bugreport_manager__start_connectivity_bugreport.borrow_args(3)
  let held0 = bugreport_fd.as_parcel_file_descriptor().as_jobject()
  args.set_obj(0, held0)
  let held1 = executor.as_executor().as_jobject()
  args.set_obj(1, held1)
  let held2 = callback.as_bugreport_manager_bugreport_callback().as_jobject()
  args.set_obj(2, held2)
  m_bugreport_manager__start_connectivity_bugreport.invoke_void(self.0, args)
  m_bugreport_manager__start_connectivity_bugreport.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
}

///|
pub fn BugreportManager::start_connectivity_bugreport_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] BugreportManager::cast(
  obj : T,
) -> BugreportManager? {
  @JniRuntime.cast(obj.as_jobject())
}
