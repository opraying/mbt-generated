///|
/// Listens for cancellation.
/// Docs: <https://developer.android.com/reference/androidx/core/os/CancellationSignal.OnCancelListener>
/// java: androidx.core.os.CancellationSignal$OnCancelListener
pub struct CancellationSignal_OnCancelListener(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CancellationSignal_OnCancelListener with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CancellationSignal_OnCancelListener with fn from_jobject(
  obj,
) {
  CancellationSignal_OnCancelListener(obj)
}

///|
pub impl @JniRuntime.JavaObject for CancellationSignal_OnCancelListener with fn static_class_name() {
  Some(b"androidx/core/os/CancellationSignal$OnCancelListener")
}

///|
pub impl Eq for CancellationSignal_OnCancelListener with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CancellationSignal_OnCancelListener with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CancellationSignal_OnCancelListener with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CancellationSignal_OnCancelListener with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CancellationSignal_OnCancelListener with Eq::{equal, not_equal}

///|
pub extend CancellationSignal_OnCancelListener with Hash::{hash_combine, hash}

///|
pub extend CancellationSignal_OnCancelListener with Show::{output, to_string}

///|
pub impl @debug.Debug for CancellationSignal_OnCancelListener with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "CancellationSignal_OnCancelListener",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CancellationSignal_OnCancelListener with @debug.Debug::{to_repr}

///|
pub(open) trait IsCancellationSignal_OnCancelListener {
  fn as_cancellation_signal_on_cancel_listener(Self) -> CancellationSignal_OnCancelListener
}

///|
pub impl IsCancellationSignal_OnCancelListener for CancellationSignal_OnCancelListener with fn as_cancellation_signal_on_cancel_listener(
  self,
) {
  self
}

///|
pub extend CancellationSignal_OnCancelListener with IsCancellationSignal_OnCancelListener::{
  as_cancellation_signal_on_cancel_listener,
}

///|
pub impl @JavaLang.IsObject for CancellationSignal_OnCancelListener with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CancellationSignal_OnCancelListener with @JavaLang.IsObject::{
  as_object,
}

///|
let m_cancellation_signal_on_cancel_listener__on_cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/CancellationSignal$OnCancelListener", b"onCancel", b"()V", false,
)

///|
/// Called when `CancellationSignal#cancel` is invoked.
/// Docs: <https://developer.android.com/reference/androidx/core/os/CancellationSignal.OnCancelListener#onCancel()>
pub fn CancellationSignal_OnCancelListener::on_cancel(
  self : CancellationSignal_OnCancelListener,
) -> Unit {
  m_cancellation_signal_on_cancel_listener__on_cancel.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] CancellationSignal_OnCancelListener::cast(
  obj : T,
) -> CancellationSignal_OnCancelListener? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.os.CancellationSignal$OnCancelListener.onCancel`.
pub fn CancellationSignal_OnCancelListener::implement(
  on_cancel : () -> Unit raise?,
) -> CancellationSignal_OnCancelListener raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/os/CancellationSignal$OnCancelListener"],
    (__sig, _args) => {
      if __sig == "onCancel()V" {
        on_cancel()
        None
      } else {
        None
      }
    },
  )
  CancellationSignal_OnCancelListener::from_jobject(__proxy)
}
