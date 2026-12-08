///|
/// Callback interface intended for use when an asynchronous operation may result in a failure.
/// signature: <R:Ljava/lang/Object;E:Ljava/lang/Throwable;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/core/os/OutcomeReceiverCompat>
/// java: androidx.core.os.OutcomeReceiverCompat
pub struct OutcomeReceiverCompat[R, E](@JniRuntime.JObject)

///|
pub impl[R, E] @JniRuntime.JavaObject for OutcomeReceiverCompat[R, E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[R, E] @JniRuntime.JavaObject for OutcomeReceiverCompat[R, E] with fn from_jobject(
  obj,
) {
  OutcomeReceiverCompat(obj)
}

///|
pub impl[R, E] @JniRuntime.JavaObject for OutcomeReceiverCompat[R, E] with fn static_class_name() {
  Some(b"androidx/core/os/OutcomeReceiverCompat")
}

///|
pub impl[R, E] Eq for OutcomeReceiverCompat[R, E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[R, E] Hash for OutcomeReceiverCompat[R, E] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[R, E] Show for OutcomeReceiverCompat[R, E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OutcomeReceiverCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OutcomeReceiverCompat with Eq::{equal, not_equal}

///|
pub extend OutcomeReceiverCompat with Hash::{hash_combine, hash}

///|
pub extend OutcomeReceiverCompat with Show::{output, to_string}

///|
pub impl[R, E] @debug.Debug for OutcomeReceiverCompat[R, E] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "OutcomeReceiverCompat",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OutcomeReceiverCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsOutcomeReceiverCompat {
  fn as_outcome_receiver_compat(Self) -> OutcomeReceiverCompat[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[R, E] IsOutcomeReceiverCompat for OutcomeReceiverCompat[R, E] with fn as_outcome_receiver_compat(
  self,
) {
  OutcomeReceiverCompat::from_jobject(self.0)
}

///|
pub extend OutcomeReceiverCompat with IsOutcomeReceiverCompat::{
  as_outcome_receiver_compat,
}

///|
pub impl[R, E] @JavaLang.IsObject for OutcomeReceiverCompat[R, E] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OutcomeReceiverCompat with @JavaLang.IsObject::{as_object}

///|
let m_outcome_receiver_compat__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/OutcomeReceiverCompat", b"onError", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Called when the asynchronous operation fails.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/androidx/core/os/OutcomeReceiverCompat#onError(java.lang.Throwable)>
pub fn[R, E : @JniRuntime.JavaObject] OutcomeReceiverCompat::on_error(
  self : OutcomeReceiverCompat[R, E],
  error : E,
) -> Unit {
  m_outcome_receiver_compat__on_error.invoke_void_obj(
    self.0,
    error.as_jobject(),
  )
}

///|
let m_outcome_receiver_compat__on_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/OutcomeReceiverCompat", b"onResult", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Called when the asynchronous operation succeeds and delivers a result value.
/// signature: (TR;)V
/// Docs: <https://developer.android.com/reference/androidx/core/os/OutcomeReceiverCompat#onResult(java.lang.Object)>
pub fn[R : @JniRuntime.JavaObject, E] OutcomeReceiverCompat::on_result(
  self : OutcomeReceiverCompat[R, E],
  result : R,
) -> Unit {
  m_outcome_receiver_compat__on_result.invoke_void_obj(
    self.0,
    result.as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject, R, E] OutcomeReceiverCompat::cast(
  obj : T,
) -> OutcomeReceiverCompat[R, E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.core.os.OutcomeReceiverCompat.onResult`.
pub fn[R : @JniRuntime.JavaObject, E] OutcomeReceiverCompat::implement(
  on_result : (R?) -> Unit raise?,
) -> OutcomeReceiverCompat[R, E] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/core/os/OutcomeReceiverCompat"],
    (__sig, __args) => {
      if __sig == "onResult(Ljava/lang/Object;)V" && __args.length() >= 1 {
        let __a0 : R? = match __args[0] {
          None => None
          Some(obj) => Some(R::from_jobject(obj))
        }
        on_result(__a0)
        None
      } else {
        None
      }
    },
  )
  OutcomeReceiverCompat::from_jobject(__proxy)
}
