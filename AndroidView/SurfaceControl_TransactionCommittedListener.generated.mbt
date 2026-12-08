///|
/// Interface to handle request to `SurfaceControl.Transaction#addTransactionCommittedListener(Executor, TransactionCommittedListener)`
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.TransactionCommittedListener>
/// java: android.view.SurfaceControl$TransactionCommittedListener
pub struct SurfaceControl_TransactionCommittedListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_TransactionCommittedListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_TransactionCommittedListener with fn from_jobject(
  obj,
) {
  SurfaceControl_TransactionCommittedListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for SurfaceControl_TransactionCommittedListener with fn static_class_name() {
  Some(b"android/view/SurfaceControl$TransactionCommittedListener")
}

///|
pub impl Eq for SurfaceControl_TransactionCommittedListener with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for SurfaceControl_TransactionCommittedListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SurfaceControl_TransactionCommittedListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SurfaceControl_TransactionCommittedListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SurfaceControl_TransactionCommittedListener with Eq::{
  equal,
  not_equal,
}

///|
pub extend SurfaceControl_TransactionCommittedListener with Hash::{
  hash_combine,
  hash,
}

///|
pub extend SurfaceControl_TransactionCommittedListener with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for SurfaceControl_TransactionCommittedListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "SurfaceControl_TransactionCommittedListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SurfaceControl_TransactionCommittedListener with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsSurfaceControl_TransactionCommittedListener {
  fn as_surface_control_transaction_committed_listener(Self) -> SurfaceControl_TransactionCommittedListener
}

///|
pub impl IsSurfaceControl_TransactionCommittedListener for SurfaceControl_TransactionCommittedListener with fn as_surface_control_transaction_committed_listener(
  self,
) {
  self
}

///|
pub extend SurfaceControl_TransactionCommittedListener with IsSurfaceControl_TransactionCommittedListener::{
  as_surface_control_transaction_committed_listener,
}

///|
pub impl @JavaLang.IsObject for SurfaceControl_TransactionCommittedListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SurfaceControl_TransactionCommittedListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_surface_control_transaction_committed_listener__on_transaction_committed : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/SurfaceControl$TransactionCommittedListener", b"onTransactionCommitted",
  b"()V", false,
)

///|
/// Invoked when the transaction has been committed in SurfaceFlinger.
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/SurfaceControl.TransactionCommittedListener#onTransactionCommitted()>
pub fn SurfaceControl_TransactionCommittedListener::on_transaction_committed(
  self : SurfaceControl_TransactionCommittedListener,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  m_surface_control_transaction_committed_listener__on_transaction_committed.invoke_void_0(
    self.0,
  )
}

///|
pub fn SurfaceControl_TransactionCommittedListener::on_transaction_committed_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] SurfaceControl_TransactionCommittedListener::cast(
  obj : T,
) -> SurfaceControl_TransactionCommittedListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.SurfaceControl$TransactionCommittedListener.onTransactionCommitted`.
pub fn SurfaceControl_TransactionCommittedListener::implement(
  on_transaction_committed : () -> Unit raise?,
) -> SurfaceControl_TransactionCommittedListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/SurfaceControl$TransactionCommittedListener"],
    (__sig, _args) => {
      if __sig == "onTransactionCommitted()V" {
        on_transaction_committed()
        None
      } else {
        None
      }
    },
  )
  SurfaceControl_TransactionCommittedListener::from_jobject(__proxy)
}
