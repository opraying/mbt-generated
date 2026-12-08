///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ConnectionlessHandwritingCallback>
/// java: android.view.inputmethod.ConnectionlessHandwritingCallback
pub struct ConnectionlessHandwritingCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ConnectionlessHandwritingCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ConnectionlessHandwritingCallback with fn from_jobject(
  obj,
) {
  ConnectionlessHandwritingCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for ConnectionlessHandwritingCallback with fn static_class_name() {
  Some(b"android/view/inputmethod/ConnectionlessHandwritingCallback")
}

///|
pub impl Eq for ConnectionlessHandwritingCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ConnectionlessHandwritingCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ConnectionlessHandwritingCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ConnectionlessHandwritingCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ConnectionlessHandwritingCallback with Eq::{equal, not_equal}

///|
pub extend ConnectionlessHandwritingCallback with Hash::{hash_combine, hash}

///|
pub extend ConnectionlessHandwritingCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for ConnectionlessHandwritingCallback with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ConnectionlessHandwritingCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ConnectionlessHandwritingCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsConnectionlessHandwritingCallback {
  fn as_connectionless_handwriting_callback(Self) -> ConnectionlessHandwritingCallback
}

///|
pub impl IsConnectionlessHandwritingCallback for ConnectionlessHandwritingCallback with fn as_connectionless_handwriting_callback(
  self,
) {
  self
}

///|
pub extend ConnectionlessHandwritingCallback with IsConnectionlessHandwritingCallback::{
  as_connectionless_handwriting_callback,
}

///|
pub impl @JavaLang.IsObject for ConnectionlessHandwritingCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ConnectionlessHandwritingCallback with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ConnectionlessHandwritingCallback#CONNECTIONLESS_HANDWRITING_ERROR_NO_TEXT_RECOGNIZED>
pub const ConnectionlessHandwritingCallback_CONNECTIONLESS_HANDWRITING_ERROR_NO_TEXT_RECOGNIZED : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ConnectionlessHandwritingCallback#CONNECTIONLESS_HANDWRITING_ERROR_OTHER>
pub const ConnectionlessHandwritingCallback_CONNECTIONLESS_HANDWRITING_ERROR_OTHER : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ConnectionlessHandwritingCallback#CONNECTIONLESS_HANDWRITING_ERROR_UNSUPPORTED>
pub const ConnectionlessHandwritingCallback_CONNECTIONLESS_HANDWRITING_ERROR_UNSUPPORTED : Int32 = 1

///|
let m_connectionless_handwriting_callback__on_error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/ConnectionlessHandwritingCallback", b"onError", b"(I)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ConnectionlessHandwritingCallback#onError(int)>
pub fn ConnectionlessHandwritingCallback::on_error(
  self : ConnectionlessHandwritingCallback,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_connectionless_handwriting_callback__on_error.invoke_void_i32(self.0, arg0)
}

///|
pub fn ConnectionlessHandwritingCallback::on_error_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_connectionless_handwriting_callback__on_result : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/ConnectionlessHandwritingCallback", b"onResult", b"(Ljava/lang/CharSequence;)V",
  false,
)

///|
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/ConnectionlessHandwritingCallback#onResult(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] ConnectionlessHandwritingCallback::on_result(
  self : ConnectionlessHandwritingCallback,
  arg0 : T,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  m_connectionless_handwriting_callback__on_result.invoke_void_obj(
    self.0,
    arg0.to_char_sequence(),
  )
}

///|
pub fn ConnectionlessHandwritingCallback::on_result_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
pub fn[T : @JniRuntime.JavaObject] ConnectionlessHandwritingCallback::cast(
  obj : T,
) -> ConnectionlessHandwritingCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.inputmethod.ConnectionlessHandwritingCallback`.
pub fn ConnectionlessHandwritingCallback::implement(
  on_result? : (@JavaLang.CharSequence) -> Unit raise?,
  on_error? : (Int32) -> Unit raise?,
) -> ConnectionlessHandwritingCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/inputmethod/ConnectionlessHandwritingCallback"],
    (__sig, __args) => {
      if __sig == "onResult(Ljava/lang/CharSequence;)V" && __args.length() >= 1 {
        match on_result {
          None => None
          Some(__cb) => {
            let __a0 : @JavaLang.CharSequence = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
            }
            __cb(__a0)
            None
          }
        }
      } else if __sig == "onError(I)V" && __args.length() >= 1 {
        match on_error {
          None => None
          Some(__cb) => {
            let __a0 = @JniRuntime.unbox_int(__args[0])
            __cb(__a0)
            None
          }
        }
      } else {
        None
      }
    },
  )
  ConnectionlessHandwritingCallback::from_jobject(__proxy)
}
