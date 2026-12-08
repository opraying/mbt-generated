///|
/// Callback interface intended for use when an asynchronous operation may result in a failure.
/// signature: <T:Ljava/lang/Object;E:Ljava/lang/Throwable;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewOutcomeReceiver>
/// java: androidx.webkit.WebViewOutcomeReceiver
pub struct WebViewOutcomeReceiver[T, E](@JniRuntime.JObject)

///|
pub impl[T, E] @JniRuntime.JavaObject for WebViewOutcomeReceiver[T, E] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T, E] @JniRuntime.JavaObject for WebViewOutcomeReceiver[T, E] with fn from_jobject(
  obj,
) {
  WebViewOutcomeReceiver(obj)
}

///|
pub impl[T, E] @JniRuntime.JavaObject for WebViewOutcomeReceiver[T, E] with fn static_class_name() {
  Some(b"androidx/webkit/WebViewOutcomeReceiver")
}

///|
pub impl[T, E] Eq for WebViewOutcomeReceiver[T, E] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T, E] Hash for WebViewOutcomeReceiver[T, E] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T, E] Show for WebViewOutcomeReceiver[T, E] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WebViewOutcomeReceiver with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WebViewOutcomeReceiver with Eq::{equal, not_equal}

///|
pub extend WebViewOutcomeReceiver with Hash::{hash_combine, hash}

///|
pub extend WebViewOutcomeReceiver with Show::{output, to_string}

///|
pub impl[T, E] @debug.Debug for WebViewOutcomeReceiver[T, E] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "WebViewOutcomeReceiver",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WebViewOutcomeReceiver with @debug.Debug::{to_repr}

///|
pub(open) trait IsWebViewOutcomeReceiver {
  fn as_web_view_outcome_receiver(Self) -> WebViewOutcomeReceiver[
    @JniRuntime.JObject,
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T, E] IsWebViewOutcomeReceiver for WebViewOutcomeReceiver[T, E] with fn as_web_view_outcome_receiver(
  self,
) {
  WebViewOutcomeReceiver::from_jobject(self.0)
}

///|
pub extend WebViewOutcomeReceiver with IsWebViewOutcomeReceiver::{
  as_web_view_outcome_receiver,
}

///|
pub impl[T, E] @JavaLang.IsObject for WebViewOutcomeReceiver[T, E] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WebViewOutcomeReceiver with @JavaLang.IsObject::{as_object}

///|
let m_web_view_outcome_receiver__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewOutcomeReceiver", b"onError", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Called when the asynchronous operation fails.
/// signature: (TE;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewOutcomeReceiver#onError(java.lang.Throwable)>
pub fn[T, E : @JniRuntime.JavaObject] WebViewOutcomeReceiver::on_error(
  self : WebViewOutcomeReceiver[T, E],
  error : E,
) -> Unit {
  m_web_view_outcome_receiver__on_error.invoke_void_obj(
    self.0,
    error.as_jobject(),
  )
}

///|
let m_web_view_outcome_receiver__on_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/webkit/WebViewOutcomeReceiver", b"onResult", b"(Ljava/lang/Object;)V",
  false,
)

///|
/// Called when the asynchronous operation succeeds and delivers a result value.
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/webkit/WebViewOutcomeReceiver#onResult(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject, E] WebViewOutcomeReceiver::on_result(
  self : WebViewOutcomeReceiver[T, E],
  result : T,
) -> Unit {
  m_web_view_outcome_receiver__on_result.invoke_void_obj(
    self.0,
    result.as_jobject(),
  )
}

///|
pub fn[W : @JniRuntime.JavaObject, T, E] WebViewOutcomeReceiver::cast(
  obj : W,
) -> WebViewOutcomeReceiver[T, E]? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.webkit.WebViewOutcomeReceiver.onResult`.
pub fn[T : @JniRuntime.JavaObject, E] WebViewOutcomeReceiver::implement(
  on_result : (T?) -> Unit raise?,
) -> WebViewOutcomeReceiver[T, E] raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/webkit/WebViewOutcomeReceiver"],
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
  WebViewOutcomeReceiver::from_jobject(__proxy)
}
