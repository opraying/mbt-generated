///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession.EventCallback>
/// java: android.view.inputmethod.InputMethodSession$EventCallback
pub struct InputMethodSession_EventCallback(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputMethodSession_EventCallback with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputMethodSession_EventCallback with fn from_jobject(
  obj,
) {
  InputMethodSession_EventCallback(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputMethodSession_EventCallback with fn static_class_name() {
  Some(b"android/view/inputmethod/InputMethodSession$EventCallback")
}

///|
pub impl Eq for InputMethodSession_EventCallback with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputMethodSession_EventCallback with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputMethodSession_EventCallback with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputMethodSession_EventCallback with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputMethodSession_EventCallback with Eq::{equal, not_equal}

///|
pub extend InputMethodSession_EventCallback with Hash::{hash_combine, hash}

///|
pub extend InputMethodSession_EventCallback with Show::{output, to_string}

///|
pub impl @debug.Debug for InputMethodSession_EventCallback with fn to_repr(self) {
  @debug.Repr::opaque_(
    "InputMethodSession_EventCallback",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend InputMethodSession_EventCallback with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputMethodSession_EventCallback {
  fn as_input_method_session_event_callback(Self) -> InputMethodSession_EventCallback
}

///|
pub impl IsInputMethodSession_EventCallback for InputMethodSession_EventCallback with fn as_input_method_session_event_callback(
  self,
) {
  self
}

///|
pub extend InputMethodSession_EventCallback with IsInputMethodSession_EventCallback::{
  as_input_method_session_event_callback,
}

///|
pub impl @JavaLang.IsObject for InputMethodSession_EventCallback with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputMethodSession_EventCallback with @JavaLang.IsObject::{as_object}

///|
let m_input_method_session_event_callback__finished_event : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/inputmethod/InputMethodSession$EventCallback", b"finishedEvent",
  b"(IZ)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/inputmethod/InputMethodSession.EventCallback#finishedEvent(int,%20boolean)>
pub fn InputMethodSession_EventCallback::finished_event(
  self : InputMethodSession_EventCallback,
  arg0 : Int32,
  arg1 : Bool,
) -> Unit {
  let args = m_input_method_session_event_callback__finished_event.borrow_args(
    2,
  )
  args.set_i32(0, arg0)
  args.set_bool(1, arg1)
  m_input_method_session_event_callback__finished_event.invoke_void(
    self.0,
    args,
  )
  m_input_method_session_event_callback__finished_event.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] InputMethodSession_EventCallback::cast(
  obj : T,
) -> InputMethodSession_EventCallback? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `android.view.inputmethod.InputMethodSession$EventCallback.finishedEvent`.
pub fn InputMethodSession_EventCallback::implement(
  finished_event : (Int32, Bool) -> Unit raise?,
) -> InputMethodSession_EventCallback raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"android/view/inputmethod/InputMethodSession$EventCallback"],
    (__sig, __args) => {
      if __sig == "finishedEvent(IZ)V" && __args.length() >= 2 {
        let __a0 = @JniRuntime.unbox_int(__args[0])
        let __a1 = @JniRuntime.unbox_bool(__args[1])
        finished_event(__a0, __a1)
        None
      } else {
        None
      }
    },
  )
  InputMethodSession_EventCallback::from_jobject(__proxy)
}
