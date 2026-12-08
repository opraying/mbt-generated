///|
/// Docs: <https://developer.android.com/reference/android/content/SyncContext>
/// java: android.content.SyncContext
pub struct SyncContext(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SyncContext with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SyncContext with fn from_jobject(obj) {
  SyncContext(obj)
}

///|
pub impl @JniRuntime.JavaObject for SyncContext with fn static_class_name() {
  Some(b"android/content/SyncContext")
}

///|
pub impl Eq for SyncContext with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SyncContext with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SyncContext with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SyncContext with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SyncContext with Eq::{equal, not_equal}

///|
pub extend SyncContext with Hash::{hash_combine, hash}

///|
pub extend SyncContext with Show::{output, to_string}

///|
pub impl @debug.Debug for SyncContext with fn to_repr(self) {
  @debug.Repr::opaque_("SyncContext", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend SyncContext with @debug.Debug::{to_repr}

///|
pub(open) trait IsSyncContext {
  fn as_sync_context(Self) -> SyncContext
}

///|
pub impl IsSyncContext for SyncContext with fn as_sync_context(self) {
  self
}

///|
pub extend SyncContext with IsSyncContext::{as_sync_context}

///|
pub impl @JavaLang.IsObject for SyncContext with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SyncContext with @JavaLang.IsObject::{as_object}

///|
let m_sync_context__on_finished : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncContext", b"onFinished", b"(Landroid/content/SyncResult;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncContext#onFinished(android.content.SyncResult)>
pub fn[T : IsSyncResult] SyncContext::on_finished(
  self : SyncContext,
  result : T,
) -> Unit {
  m_sync_context__on_finished.invoke_void_obj(
    self.0,
    result.as_sync_result().as_jobject(),
  )
}

///|
let m_sync_context__sync_context_binder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/SyncContext", b"getSyncContextBinder", b"()Landroid/os/IBinder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/SyncContext#getSyncContextBinder()>
pub fn SyncContext::sync_context_binder(
  self : SyncContext,
) -> @AndroidOs.IBinder? {
  let value = m_sync_context__sync_context_binder.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.IBinder::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SyncContext::cast(obj : T) -> SyncContext? {
  @JniRuntime.cast(obj.as_jobject())
}
