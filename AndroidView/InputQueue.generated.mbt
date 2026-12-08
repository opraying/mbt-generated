///|
/// An input queue provides a mechanism for an application to receive incoming input events.
/// Docs: <https://developer.android.com/reference/android/view/InputQueue>
/// java: android.view.InputQueue
pub struct InputQueue(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputQueue with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputQueue with fn from_jobject(obj) {
  InputQueue(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputQueue with fn static_class_name() {
  Some(b"android/view/InputQueue")
}

///|
pub impl Eq for InputQueue with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputQueue with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputQueue with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputQueue with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputQueue with Eq::{equal, not_equal}

///|
pub extend InputQueue with Hash::{hash_combine, hash}

///|
pub extend InputQueue with Show::{output, to_string}

///|
pub impl @debug.Debug for InputQueue with fn to_repr(self) {
  @debug.Repr::opaque_("InputQueue", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend InputQueue with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputQueue {
  fn as_input_queue(Self) -> InputQueue
}

///|
pub impl IsInputQueue for InputQueue with fn as_input_queue(self) {
  self
}

///|
pub extend InputQueue with IsInputQueue::{as_input_queue}

///|
pub impl @JavaLang.IsObject for InputQueue with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputQueue with @JavaLang.IsObject::{as_object}

///|
let m_input_queue__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/view/InputQueue", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/view/InputQueue#finalize()>
pub fn InputQueue::finalize(
  self : InputQueue,
) -> Unit raise @JniRuntime.JniError {
  m_input_queue__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] InputQueue::cast(obj : T) -> InputQueue? {
  @JniRuntime.cast(obj.as_jobject())
}
