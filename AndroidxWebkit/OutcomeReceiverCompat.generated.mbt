///|
/// Transition interface for `WebViewOutcomeReceiver` to support renaming in client code.
/// signature: <T:Ljava/lang/Object;E:Ljava/lang/Throwable;>Ljava/lang/Object;Landroidx/webkit/WebViewOutcomeReceiver<TT;TE;>;
/// Docs: <https://developer.android.com/reference/androidx/webkit/OutcomeReceiverCompat>
/// java: androidx.webkit.OutcomeReceiverCompat
pub struct OutcomeReceiverCompat[T, E](@JniRuntime.JObject)

///|
pub impl[T, E] @JniRuntime.JavaObject for OutcomeReceiverCompat[T, E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, E] @JniRuntime.JavaObject for OutcomeReceiverCompat[T, E] with fn from_jobject(
  obj,
) {
  OutcomeReceiverCompat(obj)
}

///|
pub impl[T, E] @JniRuntime.JavaObject for OutcomeReceiverCompat[T, E] with fn static_class_name() {
  Some(b"androidx/webkit/OutcomeReceiverCompat")
}

///|
pub impl[T, E] Eq for OutcomeReceiverCompat[T, E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T, E] Hash for OutcomeReceiverCompat[T, E] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, E] Show for OutcomeReceiverCompat[T, E] with fn output(self, logger) {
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
pub impl[T, E] @debug.Debug for OutcomeReceiverCompat[T, E] with fn to_repr(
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
pub impl[T, E] IsOutcomeReceiverCompat for OutcomeReceiverCompat[T, E] with fn as_outcome_receiver_compat(
  self,
) {
  OutcomeReceiverCompat::from_jobject(self.0)
}

///|
pub extend OutcomeReceiverCompat with IsOutcomeReceiverCompat::{
  as_outcome_receiver_compat,
}

///|
pub impl[T, E] IsWebViewOutcomeReceiver for OutcomeReceiverCompat[T, E] with fn as_web_view_outcome_receiver(
  self,
) {
  WebViewOutcomeReceiver::from_jobject(self.0)
}

///|
pub extend OutcomeReceiverCompat with IsWebViewOutcomeReceiver::{
  as_web_view_outcome_receiver,
}

///|
pub impl[T, E] @JavaLang.IsObject for OutcomeReceiverCompat[T, E] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OutcomeReceiverCompat with @JavaLang.IsObject::{as_object}

///|
pub fn[W : @JniRuntime.JavaObject, T, E] OutcomeReceiverCompat::cast(
  obj : W,
) -> OutcomeReceiverCompat[T, E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Called when the asynchronous operation succeeds and delivers a result value.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewOutcomeReceiver#onResult(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, E] OutcomeReceiverCompat::on_result(
  self : OutcomeReceiverCompat[T, E],
  result : T,
) -> Unit {
  let super_ : WebViewOutcomeReceiver[T, E] = WebViewOutcomeReceiver::from_jobject(
    self.0,
  )
  super_.on_result(result)
}

///|
/// Called when the asynchronous operation fails.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewOutcomeReceiver#onError(java.lang.Throwable)>
pub fn[T, E : @JniRuntime.JavaObject] OutcomeReceiverCompat::on_error(
  self : OutcomeReceiverCompat[T, E],
  error : E,
) -> Unit {
  let super_ : WebViewOutcomeReceiver[T, E] = WebViewOutcomeReceiver::from_jobject(
    self.0,
  )
  super_.on_error(error)
}

///|
/// Proxy implementing `androidx.webkit.OutcomeReceiverCompat.onResult`.
pub fn[T : @JniRuntime.JavaObject, E] OutcomeReceiverCompat::implement(
  on_result : (T?) -> Unit raise?,
) -> OutcomeReceiverCompat[T, E] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/OutcomeReceiverCompat"],
    (__sig, __args) => {
      if __sig == "onResult(Ljava/lang/Object;)V" && __args.length() >= 1 {
        let __a0 : T? = match __args[0] {
          None => None
          Some(obj) => Some(T::from_jobject(obj))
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
