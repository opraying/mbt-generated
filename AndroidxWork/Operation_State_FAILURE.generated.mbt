///|
/// This represents an `Operation` which has failed.
/// Docs: <https://developer.android.com/reference/androidx/work/Operation.State.FAILURE>
/// java: androidx.work.Operation$State$FAILURE
pub struct Operation_State_FAILURE(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Operation_State_FAILURE with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Operation_State_FAILURE with fn from_jobject(
  obj,
) {
  Operation_State_FAILURE(obj)
}

///|
pub impl @JniRuntime.JavaObject for Operation_State_FAILURE with fn static_class_name() {
  Some(b"androidx/work/Operation$State$FAILURE")
}

///|
pub impl Eq for Operation_State_FAILURE with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Operation_State_FAILURE with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Operation_State_FAILURE with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Operation_State_FAILURE with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Operation_State_FAILURE with Eq::{equal, not_equal}

///|
pub extend Operation_State_FAILURE with Hash::{hash_combine, hash}

///|
pub extend Operation_State_FAILURE with Show::{output, to_string}

///|
pub impl @debug.Debug for Operation_State_FAILURE with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Operation_State_FAILURE",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Operation_State_FAILURE with @debug.Debug::{to_repr}

///|
pub(open) trait IsOperation_State_FAILURE {
  fn as_operation_state_failure(Self) -> Operation_State_FAILURE
}

///|
pub impl IsOperation_State_FAILURE for Operation_State_FAILURE with fn as_operation_state_failure(
  self,
) {
  self
}

///|
pub extend Operation_State_FAILURE with IsOperation_State_FAILURE::{
  as_operation_state_failure,
}

///|
pub impl IsOperation_State for Operation_State_FAILURE with fn as_operation_state(
  self,
) {
  Operation_State::from_jobject(self.0)
}

///|
pub extend Operation_State_FAILURE with IsOperation_State::{as_operation_state}

///|
pub impl @JavaLang.IsObject for Operation_State_FAILURE with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Operation_State_FAILURE with @JavaLang.IsObject::{as_object}

///|
let m_operation_state_failure__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Operation$State$FAILURE", b"<init>", b"(Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Operation.State.FAILURE#FAILURE(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Operation_State_FAILURE::new(
  exception : T,
) -> Operation_State_FAILURE {
  let made = m_operation_state_failure__new.invoke_new_obj(
    exception.as_throwable().as_jobject(),
  )
  match made {
    Some(obj) => Operation_State_FAILURE::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Operation_State_FAILURE::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_operation_state_failure__throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Operation$State$FAILURE", b"getThrowable", b"()Ljava/lang/Throwable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Operation.State.FAILURE#getThrowable()>
pub fn Operation_State_FAILURE::throwable(
  self : Operation_State_FAILURE,
) -> @JavaLang.Throwable {
  let value = m_operation_state_failure__throwable.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Throwable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Throwable::from_jobject(obj)
  }
}

///|
let m_operation_state_failure__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Operation$State$FAILURE", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Operation.State.FAILURE#toString()>
pub fn Operation_State_FAILURE::to_string_(
  self : Operation_State_FAILURE,
) -> String {
  let value = m_operation_state_failure__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Operation_State_FAILURE::cast(
  obj : T,
) -> Operation_State_FAILURE? {
  @JniRuntime.cast(obj.as_jobject())
}
