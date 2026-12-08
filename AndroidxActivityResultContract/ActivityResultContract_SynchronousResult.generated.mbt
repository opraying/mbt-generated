///|
/// signature: <T:Ljava/lang/Object;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract.SynchronousResult>
/// java: androidx.activity.result.contract.ActivityResultContract$SynchronousResult
pub struct ActivityResultContract_SynchronousResult[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ActivityResultContract_SynchronousResult[
  T,
] with fn as_jobject(self) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ActivityResultContract_SynchronousResult[
  T,
] with fn from_jobject(obj) {
  ActivityResultContract_SynchronousResult(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ActivityResultContract_SynchronousResult[
  T,
] with fn static_class_name() {
  Some(
    b"androidx/activity/result/contract/ActivityResultContract$SynchronousResult",
  )
}

///|
pub impl[T] Eq for ActivityResultContract_SynchronousResult[T] with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ActivityResultContract_SynchronousResult[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ActivityResultContract_SynchronousResult[T] with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ActivityResultContract_SynchronousResult with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ActivityResultContract_SynchronousResult with Eq::{equal, not_equal}

///|
pub extend ActivityResultContract_SynchronousResult with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ActivityResultContract_SynchronousResult with Show::{
  output,
  to_string,
}

///|
pub impl[T] @debug.Debug for ActivityResultContract_SynchronousResult[T] with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ActivityResultContract_SynchronousResult",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ActivityResultContract_SynchronousResult with @debug.Debug::{to_repr}

///|
pub(open) trait IsActivityResultContract_SynchronousResult {
  fn as_activity_result_contract_synchronous_result(Self) -> ActivityResultContract_SynchronousResult[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsActivityResultContract_SynchronousResult for ActivityResultContract_SynchronousResult[
  T,
] with fn as_activity_result_contract_synchronous_result(self) {
  ActivityResultContract_SynchronousResult::from_jobject(self.0)
}

///|
pub extend ActivityResultContract_SynchronousResult with IsActivityResultContract_SynchronousResult::{
  as_activity_result_contract_synchronous_result,
}

///|
pub impl[T] @JavaLang.IsObject for ActivityResultContract_SynchronousResult[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ActivityResultContract_SynchronousResult with @JavaLang.IsObject::{
  as_object,
}

///|
let m_activity_result_contract_synchronous_result__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContract$SynchronousResult",
  b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// signature: (TT;)V
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract.SynchronousResult#SynchronousResult(java.lang.Object)>
pub fn[T : @JniRuntime.JavaObject] ActivityResultContract_SynchronousResult::new(
  value : T,
) -> ActivityResultContract_SynchronousResult[T] {
  let made = m_activity_result_contract_synchronous_result__new.invoke_new_obj(
    value.as_jobject(),
  )
  match made {
    Some(obj) => ActivityResultContract_SynchronousResult::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ActivityResultContract_SynchronousResult::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_activity_result_contract_synchronous_result__value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/result/contract/ActivityResultContract$SynchronousResult",
  b"getValue", b"()Ljava/lang/Object;", false,
)

///|
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/androidx/activity/result/contract/ActivityResultContract.SynchronousResult#getValue()>
pub fn[T : @JniRuntime.JavaObject] ActivityResultContract_SynchronousResult::value(
  self : ActivityResultContract_SynchronousResult[T],
) -> T? {
  let value = m_activity_result_contract_synchronous_result__value.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ActivityResultContract_SynchronousResult::cast(
  obj : W,
) -> ActivityResultContract_SynchronousResult[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
