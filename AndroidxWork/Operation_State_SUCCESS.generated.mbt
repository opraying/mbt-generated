///|
/// This represents an `Operation` which is successful.
/// Docs: <https://developer.android.com/reference/androidx/work/Operation.State.SUCCESS>
/// java: androidx.work.Operation$State$SUCCESS
pub struct Operation_State_SUCCESS(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Operation_State_SUCCESS with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Operation_State_SUCCESS with fn from_jobject(
  obj,
) {
  Operation_State_SUCCESS(obj)
}

///|
pub impl @JniRuntime.JavaObject for Operation_State_SUCCESS with fn static_class_name() {
  Some(b"androidx/work/Operation$State$SUCCESS")
}

///|
pub impl Eq for Operation_State_SUCCESS with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Operation_State_SUCCESS with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Operation_State_SUCCESS with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Operation_State_SUCCESS with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Operation_State_SUCCESS with Eq::{equal, not_equal}

///|
pub extend Operation_State_SUCCESS with Hash::{hash_combine, hash}

///|
pub extend Operation_State_SUCCESS with Show::{output, to_string}

///|
pub impl @debug.Debug for Operation_State_SUCCESS with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Operation_State_SUCCESS",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Operation_State_SUCCESS with @debug.Debug::{to_repr}

///|
pub(open) trait IsOperation_State_SUCCESS {
  fn as_operation_state_success(Self) -> Operation_State_SUCCESS
}

///|
pub impl IsOperation_State_SUCCESS for Operation_State_SUCCESS with fn as_operation_state_success(
  self,
) {
  self
}

///|
pub extend Operation_State_SUCCESS with IsOperation_State_SUCCESS::{
  as_operation_state_success,
}

///|
pub impl IsOperation_State for Operation_State_SUCCESS with fn as_operation_state(
  self,
) {
  Operation_State::from_jobject(self.0)
}

///|
pub extend Operation_State_SUCCESS with IsOperation_State::{as_operation_state}

///|
pub impl @JavaLang.IsObject for Operation_State_SUCCESS with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Operation_State_SUCCESS with @JavaLang.IsObject::{as_object}

///|
let m_operation_state_success__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Operation$State$SUCCESS", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Operation.State.SUCCESS#toString()>
pub fn Operation_State_SUCCESS::to_string_(
  self : Operation_State_SUCCESS,
) -> String {
  let value = m_operation_state_success__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Operation_State_SUCCESS::cast(
  obj : T,
) -> Operation_State_SUCCESS? {
  @JniRuntime.cast(obj.as_jobject())
}
