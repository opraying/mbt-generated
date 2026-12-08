///|
/// Description of a Activity execution result to return to the original activity.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityResult>
/// java: android.app.Instrumentation$ActivityResult
pub struct Instrumentation_ActivityResult(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Instrumentation_ActivityResult with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Instrumentation_ActivityResult with fn from_jobject(
  obj,
) {
  Instrumentation_ActivityResult(obj)
}

///|
pub impl @JniRuntime.JavaObject for Instrumentation_ActivityResult with fn static_class_name() {
  Some(b"android/app/Instrumentation$ActivityResult")
}

///|
pub impl Eq for Instrumentation_ActivityResult with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Instrumentation_ActivityResult with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Instrumentation_ActivityResult with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Instrumentation_ActivityResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Instrumentation_ActivityResult with Eq::{equal, not_equal}

///|
pub extend Instrumentation_ActivityResult with Hash::{hash_combine, hash}

///|
pub extend Instrumentation_ActivityResult with Show::{output, to_string}

///|
pub impl @debug.Debug for Instrumentation_ActivityResult with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Instrumentation_ActivityResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Instrumentation_ActivityResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsInstrumentation_ActivityResult {
  fn as_instrumentation_activity_result(Self) -> Instrumentation_ActivityResult
}

///|
pub impl IsInstrumentation_ActivityResult for Instrumentation_ActivityResult with fn as_instrumentation_activity_result(
  self,
) {
  self
}

///|
pub extend Instrumentation_ActivityResult with IsInstrumentation_ActivityResult::{
  as_instrumentation_activity_result,
}

///|
pub impl @JavaLang.IsObject for Instrumentation_ActivityResult with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Instrumentation_ActivityResult with @JavaLang.IsObject::{as_object}

///|
let m_instrumentation_activity_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityResult", b"<init>", b"(ILandroid/content/Intent;)V",
  false,
)

///|
/// Create a new activity result.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityResult#ActivityResult(int,%20android.content.Intent)>
pub fn[T : @AndroidContent.IsIntent] Instrumentation_ActivityResult::new(
  result_code : Int32,
  result_data : T,
) -> Instrumentation_ActivityResult {
  let args = m_instrumentation_activity_result__new.borrow_args(2)
  args.set_i32(0, result_code)
  let held1 = result_data.as_intent().as_jobject()
  args.set_obj(1, held1)
  let made = m_instrumentation_activity_result__new.invoke_new(args)
  m_instrumentation_activity_result__new.release_args()
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => Instrumentation_ActivityResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Instrumentation_ActivityResult::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_instrumentation_activity_result__result_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityResult", b"getResultCode", b"()I", false,
)

///|
/// Retrieve the result code contained in this result.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityResult#getResultCode()>
pub fn Instrumentation_ActivityResult::result_code(
  self : Instrumentation_ActivityResult,
) -> Int32 {
  let value = m_instrumentation_activity_result__result_code.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_instrumentation_activity_result__result_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/app/Instrumentation$ActivityResult", b"getResultData", b"()Landroid/content/Intent;",
  false,
)

///|
/// Retrieve the data contained in this result.
/// Docs: <https://developer.android.com/reference/android/app/Instrumentation.ActivityResult#getResultData()>
pub fn Instrumentation_ActivityResult::result_data(
  self : Instrumentation_ActivityResult,
) -> @AndroidContent.Intent? {
  let value = m_instrumentation_activity_result__result_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@AndroidContent.Intent::from_jobject(obj))
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Instrumentation_ActivityResult::cast(
  obj : T,
) -> Instrumentation_ActivityResult? {
  @JniRuntime.cast(obj.as_jobject())
}
