///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod.SessionCallback>
/// java: android.view.inputmethod.InputMethod$SessionCallback
pub struct InputMethod_SessionCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMethod_SessionCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMethod_SessionCallback with fn from_jobject(
  obj,
) {
  InputMethod_SessionCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMethod_SessionCallback with fn static_class_name() {
  Some(b"android/view/inputmethod/InputMethod$SessionCallback")
}

///|
pub impl Eq for InputMethod_SessionCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMethod_SessionCallback with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMethod_SessionCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMethod_SessionCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMethod_SessionCallback with Eq::{equal, not_equal}

///|
pub extend InputMethod_SessionCallback with Hash::{hash_combine, hash}

///|
pub extend InputMethod_SessionCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMethod_SessionCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputMethod_SessionCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputMethod_SessionCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMethod_SessionCallback {
  fn as_input_method_session_callback(Self) -> InputMethod_SessionCallback
}

///|
pub impl IsInputMethod_SessionCallback for InputMethod_SessionCallback with fn as_input_method_session_callback(
  self,
) {
  self
}

///|
pub extend InputMethod_SessionCallback with IsInputMethod_SessionCallback::{
  as_input_method_session_callback,
}

///|
pub impl @JavaLang.IsObject for InputMethod_SessionCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMethod_SessionCallback with @JavaLang.IsObject::{as_object}

///|
let m_input_method_session_callback__session_created : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethod$SessionCallback", b"sessionCreated", b"(Landroid/view/inputmethod/InputMethodSession;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethod.SessionCallback#sessionCreated(android.view.inputmethod.InputMethodSession)>
pub fn[T : IsInputMethodSession] InputMethod_SessionCallback::session_created(
  self : InputMethod_SessionCallback,
  arg0 : T,
) -> Unit {
  m_input_method_session_callback__session_created.invoke_void_obj(
    self.0,
    arg0.as_input_method_session().as_jobject(),
  )
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMethod_SessionCallback::cast(
  obj : T,
) -> InputMethod_SessionCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.inputmethod.InputMethod$SessionCallback.sessionCreated`.
pub fn InputMethod_SessionCallback::implement(
  session_created : (InputMethodSession?) -> Unit raise?,
) -> InputMethod_SessionCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/inputmethod/InputMethod$SessionCallback"],
    (__sig, __args) => {
      if __sig ==
        "sessionCreated(Landroid/view/inputmethod/InputMethodSession;)V" &&
        __args.length() >= 1 {
        let __a0 : InputMethodSession? = match __args[0] {
          None => None
          Some(obj) => Some(InputMethodSession::from_jobject(obj))
        }
        session_created(__a0)
        None
      } else {
        None
      }
    },
  )
  InputMethod_SessionCallback::from_jobject(__proxy)
}
