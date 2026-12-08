///|
/// Static library support version of the framework's `android.os.CancellationSignal`.
/// Docs: <https://developer.android.com/reference/androidx/core/os/CancellationSignal>
/// java: androidx.core.os.CancellationSignal
pub struct CancellationSignal(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CancellationSignal with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CancellationSignal with fn from_jobject(obj) {
  CancellationSignal(obj)
}

///|
pub impl @JniRuntime.JavaObject for CancellationSignal with fn static_class_name() {
  Some(b"androidx/core/os/CancellationSignal")
}

///|
pub impl Eq for CancellationSignal with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CancellationSignal with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CancellationSignal with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CancellationSignal with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CancellationSignal with Eq::{equal, not_equal}

///|
pub extend CancellationSignal with Hash::{hash_combine, hash}

///|
pub extend CancellationSignal with Show::{output, to_string}

///|
pub impl @debug.Debug for CancellationSignal with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CancellationSignal",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CancellationSignal with @debug.Debug::{to_repr}

///|
pub(open) trait IsCancellationSignal {
  fn as_cancellation_signal(Self) -> CancellationSignal
}

///|
pub impl IsCancellationSignal for CancellationSignal with fn as_cancellation_signal(
  self,
) {
  self
}

///|
pub extend CancellationSignal with IsCancellationSignal::{
  as_cancellation_signal,
}

///|
pub impl @JavaLang.IsObject for CancellationSignal with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CancellationSignal with @JavaLang.IsObject::{as_object}

///|
let m_cancellation_signal__cancel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/CancellationSignal", b"cancel", b"()V", false,
)

///|
/// Cancels the operation and signals the cancellation listener.
/// Docs: <https://developer.android.com/reference/androidx/core/os/CancellationSignal#cancel()>
pub fn CancellationSignal::cancel(self : CancellationSignal) -> Unit {
  m_cancellation_signal__cancel.invoke_void_0(self.0)
}

///|
let m_cancellation_signal__cancellation_signal_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/CancellationSignal", b"getCancellationSignalObject", b"()Ljava/lang/Object;",
  false,
)

///|
/// Gets the framework `android.os.CancellationSignal` associated with this object.
/// Docs: <https://developer.android.com/reference/androidx/core/os/CancellationSignal#getCancellationSignalObject()>
pub fn CancellationSignal::cancellation_signal_object(
  self : CancellationSignal,
) -> @JavaLang.Object? {
  let value = m_cancellation_signal__cancellation_signal_object.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
let m_cancellation_signal__is_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/CancellationSignal", b"isCanceled", b"()Z", false,
)

///|
/// Returns true if the operation has been canceled.
/// Docs: <https://developer.android.com/reference/androidx/core/os/CancellationSignal#isCanceled()>
pub fn CancellationSignal::is_canceled(self : CancellationSignal) -> Bool {
  let value = m_cancellation_signal__is_canceled.invoke_bool_0(self.0)
  value
}

///|
let m_cancellation_signal__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/CancellationSignal", b"<init>", b"()V", false,
)

///|
/// Creates a cancellation signal, initially not canceled.
/// Docs: <https://developer.android.com/reference/androidx/core/os/CancellationSignal#CancellationSignal()>
pub fn CancellationSignal::new() -> CancellationSignal {
  let made = m_cancellation_signal__new.invoke_new_0()
  match made {
    Some(obj) => CancellationSignal::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CancellationSignal::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cancellation_signal__set_on_cancel_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/CancellationSignal", b"setOnCancelListener", b"(Landroidx/core/os/CancellationSignal$OnCancelListener;)V",
  false,
)

///|
/// Sets the cancellation listener to be called when canceled.
/// Docs: <https://developer.android.com/reference/androidx/core/os/CancellationSignal#setOnCancelListener(androidx.core.os.CancellationSignal.OnCancelListener)>
pub fn[T : IsCancellationSignal_OnCancelListener] CancellationSignal::set_on_cancel_listener(
  self : CancellationSignal,
  listener : T,
) -> Unit {
  m_cancellation_signal__set_on_cancel_listener.invoke_void_obj(
    self.0,
    listener.as_cancellation_signal_on_cancel_listener().as_jobject(),
  )
}

///|
let m_cancellation_signal__throw_if_canceled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/CancellationSignal", b"throwIfCanceled", b"()V", false,
)

///|
/// Throws `OperationCanceledException` if the operation has been canceled.
/// Docs: <https://developer.android.com/reference/androidx/core/os/CancellationSignal#throwIfCanceled()>
pub fn CancellationSignal::throw_if_canceled(self : CancellationSignal) -> Unit {
  m_cancellation_signal__throw_if_canceled.invoke_void_0(self.0)
}

///|
pub fn[T : @JniRuntime.JavaObject] CancellationSignal::cast(
  obj : T,
) -> CancellationSignal? {
  @JniRuntime.cast(obj.as_jobject())
}
