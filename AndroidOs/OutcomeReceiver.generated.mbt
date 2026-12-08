///|
/// Callback interface intended for use when an asynchronous operation may result in a failure.
/// signature: <R:Ljava/lang/Object;E:Ljava/lang/Throwable;>Ljava/lang/Object;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/OutcomeReceiver>
/// java: android.os.OutcomeReceiver
pub struct OutcomeReceiver[R, E](@JniRuntime.JObject)

///|
pub impl[R, E] @JniRuntime.JavaObject for OutcomeReceiver[R, E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[R, E] @JniRuntime.JavaObject for OutcomeReceiver[R, E] with fn from_jobject(
  obj,
) {
  OutcomeReceiver(obj)
}

///|
pub impl[R, E] @JniRuntime.JavaObject for OutcomeReceiver[R, E] with fn static_class_name() {
  Some(b"android/os/OutcomeReceiver")
}

///|
pub impl[R, E] Eq for OutcomeReceiver[R, E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[R, E] Hash for OutcomeReceiver[R, E] with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[R, E] Show for OutcomeReceiver[R, E] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OutcomeReceiver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OutcomeReceiver with Eq::{equal, not_equal}

///|
pub extend OutcomeReceiver with Hash::{hash_combine, hash}

///|
pub extend OutcomeReceiver with Show::{output, to_string}

///|
pub impl[R, E] @debug.Debug for OutcomeReceiver[R, E] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OutcomeReceiver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OutcomeReceiver with @debug.Debug::{to_repr}

///|
pub(open) trait IsOutcomeReceiver {
  fn as_outcome_receiver(Self) -> OutcomeReceiver[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[R, E] IsOutcomeReceiver for OutcomeReceiver[R, E] with fn as_outcome_receiver(
  self,
) {
  OutcomeReceiver::from_jobject(self.0)
}

///|
pub extend OutcomeReceiver with IsOutcomeReceiver::{as_outcome_receiver}

///|
pub impl[R, E] @JavaLang.IsObject for OutcomeReceiver[R, E] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OutcomeReceiver with @JavaLang.IsObject::{as_object}

///|
let m_outcome_receiver__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/OutcomeReceiver", b"onError", b"(Ljava/lang/Throwable;)V", false,
)

///|
/// Called when the asynchronous operation fails.
/// signature: (TE;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/OutcomeReceiver#onError(java.lang.Throwable)>
pub fn[R, E : @JniRuntime.JavaObject] OutcomeReceiver::on_error(
  self : OutcomeReceiver[R, E],
  error : E,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_outcome_receiver__on_error.invoke_void_obj(self.0, error.as_jobject())
}

///|
pub fn OutcomeReceiver::on_error_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_outcome_receiver__on_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/OutcomeReceiver", b"onResult", b"(Ljava/lang/Object;)V", false,
)

///|
/// Called when the asynchronous operation succeeds and delivers a result value.
/// signature: (TR;)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/OutcomeReceiver#onResult(java.lang.Object)>
pub fn[R : @JniRuntime.JavaObject, E] OutcomeReceiver::on_result(
  self : OutcomeReceiver[R, E],
  result : R,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_outcome_receiver__on_result.invoke_void_obj(self.0, result.as_jobject())
}

///|
pub fn OutcomeReceiver::on_result_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject, R, E] OutcomeReceiver::cast(
  obj : T,
) -> OutcomeReceiver[R, E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.os.OutcomeReceiver.onResult`.
pub fn[R : @JniRuntime.JavaObject, E] OutcomeReceiver::implement(
  on_result : (R?) -> Unit raise?,
) -> OutcomeReceiver[R, E] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig([b"android/os/OutcomeReceiver"], (
    __sig,
    __args,
  ) => {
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
  })
  OutcomeReceiver::from_jobject(__proxy)
}
