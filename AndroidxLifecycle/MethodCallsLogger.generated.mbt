///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MethodCallsLogger>
/// java: androidx.lifecycle.MethodCallsLogger
pub struct MethodCallsLogger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MethodCallsLogger with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MethodCallsLogger with fn from_jobject(obj) {
  MethodCallsLogger(obj)
}

///|
pub impl @JniRuntime.JavaObject for MethodCallsLogger with fn static_class_name() {
  Some(b"androidx/lifecycle/MethodCallsLogger")
}

///|
pub impl Eq for MethodCallsLogger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MethodCallsLogger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MethodCallsLogger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MethodCallsLogger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MethodCallsLogger with Eq::{equal, not_equal}

///|
pub extend MethodCallsLogger with Hash::{hash_combine, hash}

///|
pub extend MethodCallsLogger with Show::{output, to_string}

///|
pub impl @debug.Debug for MethodCallsLogger with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MethodCallsLogger",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MethodCallsLogger with @debug.Debug::{to_repr}

///|
pub(open) trait IsMethodCallsLogger {
  fn as_method_calls_logger(Self) -> MethodCallsLogger
}

///|
pub impl IsMethodCallsLogger for MethodCallsLogger with fn as_method_calls_logger(
  self,
) {
  self
}

///|
pub extend MethodCallsLogger with IsMethodCallsLogger::{as_method_calls_logger}

///|
pub impl @JavaLang.IsObject for MethodCallsLogger with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MethodCallsLogger with @JavaLang.IsObject::{as_object}

///|
let m_method_calls_logger__approve_call : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MethodCallsLogger", b"approveCall", b"(Ljava/lang/String;I)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MethodCallsLogger#approveCall(java.lang.String,%20int)>
pub fn MethodCallsLogger::approve_call(
  self : MethodCallsLogger,
  name : String,
  type_ : Int32,
) -> Bool {
  let args = m_method_calls_logger__approve_call.borrow_args(2)
  args.set_string(0, name)
  args.set_i32(1, type_)
  let value = m_method_calls_logger__approve_call.invoke_bool(self.0, args)
  args.drop_locals()
  m_method_calls_logger__approve_call.release_args()
  value
}

///|
let m_method_calls_logger__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/lifecycle/MethodCallsLogger", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/lifecycle/MethodCallsLogger#MethodCallsLogger()>
pub fn MethodCallsLogger::new() -> MethodCallsLogger {
  let made = m_method_calls_logger__new.invoke_new_0()
  match made {
    Some(obj) => MethodCallsLogger::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MethodCallsLogger::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MethodCallsLogger::cast(
  obj : T,
) -> MethodCallsLogger? {
  @JniRuntime.cast(obj.as_jobject())
}
