///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SurfaceSyncGroup>
/// java: android.window.SurfaceSyncGroup
pub struct SurfaceSyncGroup(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceSyncGroup with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceSyncGroup with fn from_jobject(obj) {
  SurfaceSyncGroup(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceSyncGroup with fn static_class_name() {
  Some(b"android/window/SurfaceSyncGroup")
}

///|
pub impl Eq for SurfaceSyncGroup with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceSyncGroup with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceSyncGroup with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceSyncGroup with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceSyncGroup with Eq::{equal, not_equal}

///|
pub extend SurfaceSyncGroup with Hash::{hash_combine, hash}

///|
pub extend SurfaceSyncGroup with Show::{output, to_string}

///|
pub impl @debug.Debug for SurfaceSyncGroup with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SurfaceSyncGroup",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceSyncGroup with @debug.Debug::{to_repr}

///|
pub(open) trait IsSurfaceSyncGroup {
  fn as_surface_sync_group(Self) -> SurfaceSyncGroup
}

///|
pub impl IsSurfaceSyncGroup for SurfaceSyncGroup with fn as_surface_sync_group(
  self,
) {
  self
}

///|
pub extend SurfaceSyncGroup with IsSurfaceSyncGroup::{as_surface_sync_group}

///|
pub impl @JavaLang.IsObject for SurfaceSyncGroup with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceSyncGroup with @JavaLang.IsObject::{as_object}

///|
let m_surface_sync_group__add : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SurfaceSyncGroup", b"add", b"(Landroid/view/AttachedSurfaceControl;Ljava/lang/Runnable;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SurfaceSyncGroup#add(android.view.AttachedSurfaceControl,%20java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SurfaceSyncGroup::add(
  self : SurfaceSyncGroup,
  attached_surface_control : @JniRuntime.JObject?,
  runnable : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_surface_sync_group__add.borrow_args(2)
  let held0 = match attached_surface_control {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  args.set_obj(0, held0)
  let held1 = match runnable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_surface_sync_group__add.invoke_bool(self.0, args)
  m_surface_sync_group__add.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn SurfaceSyncGroup::add_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_surface_sync_group__add_surface_package_runnable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SurfaceSyncGroup", b"add", b"(Landroid/view/SurfaceControlViewHost$SurfacePackage;Ljava/lang/Runnable;)Z",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SurfaceSyncGroup#add(android.view.SurfaceControlViewHost.SurfacePackage,%20java.lang.Runnable)>
pub fn[T : @JavaLang.IsRunnable] SurfaceSyncGroup::add_surface_package_runnable(
  self : SurfaceSyncGroup,
  surface_package : @JniRuntime.JObject,
  runnable : T?,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_surface_sync_group__add_surface_package_runnable.borrow_args(2)
  let held0 = surface_package.as_jobject()
  args.set_obj(0, held0)
  let held1 = match runnable {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_runnable().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_surface_sync_group__add_surface_package_runnable.invoke_bool(
    self.0,
    args,
  )
  m_surface_sync_group__add_surface_package_runnable.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn SurfaceSyncGroup::add_surface_package_runnable_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_surface_sync_group__add_transaction : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SurfaceSyncGroup", b"addTransaction", b"(Landroid/view/SurfaceControl$Transaction;)V",
  false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SurfaceSyncGroup#addTransaction(android.view.SurfaceControl.Transaction)>
pub fn SurfaceSyncGroup::add_transaction(
  self : SurfaceSyncGroup,
  transaction : @JniRuntime.JObject,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_surface_sync_group__add_transaction.invoke_void_obj(
    self.0,
    transaction.as_jobject(),
  )
}

///|
pub fn SurfaceSyncGroup::add_transaction_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_surface_sync_group__mark_sync_ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SurfaceSyncGroup", b"markSyncReady", b"()V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SurfaceSyncGroup#markSyncReady()>
pub fn SurfaceSyncGroup::mark_sync_ready(
  self : SurfaceSyncGroup,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_surface_sync_group__mark_sync_ready.invoke_void_0(self.0)
}

///|
pub fn SurfaceSyncGroup::mark_sync_ready_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_surface_sync_group__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/window/SurfaceSyncGroup", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/window/SurfaceSyncGroup#SurfaceSyncGroup(java.lang.String)>
pub fn SurfaceSyncGroup::new(
  name : String,
) -> SurfaceSyncGroup raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_surface_sync_group__new.borrow_args(1)
  args.set_string(0, name)
  let made = m_surface_sync_group__new.invoke_new(args)
  args.drop_locals()
  m_surface_sync_group__new.release_args()
  match made {
    Some(obj) => SurfaceSyncGroup::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SurfaceSyncGroup::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn SurfaceSyncGroup::new_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceSyncGroup::cast(
  obj : T,
) -> SurfaceSyncGroup? {
  @JniRuntime.cast(obj.as_jobject())
}
