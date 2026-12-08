///|
/// Used to indicate that the work completed with a permanent failure.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Failure>
/// java: androidx.work.ListenableWorker$Result$Failure
pub struct ListenableWorker_Result_Failure(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result_Failure with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result_Failure with fn from_jobject(
  obj,
) {
  ListenableWorker_Result_Failure(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result_Failure with fn static_class_name() {
  Some(b"androidx/work/ListenableWorker$Result$Failure")
}

///|
pub impl Eq for ListenableWorker_Result_Failure with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListenableWorker_Result_Failure with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListenableWorker_Result_Failure with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListenableWorker_Result_Failure with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListenableWorker_Result_Failure with Eq::{equal, not_equal}

///|
pub extend ListenableWorker_Result_Failure with Hash::{hash_combine, hash}

///|
pub extend ListenableWorker_Result_Failure with Show::{output, to_string}

///|
pub impl @debug.Debug for ListenableWorker_Result_Failure with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListenableWorker_Result_Failure",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListenableWorker_Result_Failure with @debug.Debug::{to_repr}

///|
pub(open) trait IsListenableWorker_Result_Failure {
  fn as_listenable_worker_result_failure(Self) -> ListenableWorker_Result_Failure
}

///|
pub impl IsListenableWorker_Result_Failure for ListenableWorker_Result_Failure with fn as_listenable_worker_result_failure(
  self,
) {
  self
}

///|
pub extend ListenableWorker_Result_Failure with IsListenableWorker_Result_Failure::{
  as_listenable_worker_result_failure,
}

///|
pub impl IsListenableWorker_Result for ListenableWorker_Result_Failure with fn as_listenable_worker_result(
  self,
) {
  ListenableWorker_Result::from_jobject(self.0)
}

///|
pub extend ListenableWorker_Result_Failure with IsListenableWorker_Result::{
  as_listenable_worker_result,
}

///|
pub impl @JavaLang.IsObject for ListenableWorker_Result_Failure with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListenableWorker_Result_Failure with @JavaLang.IsObject::{as_object}

///|
let m_listenable_worker_result_failure__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Failure", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Failure#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListenableWorker_Result_Failure::equals(
  self : ListenableWorker_Result_Failure,
  o : T,
) -> Bool {
  let value = m_listenable_worker_result_failure__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_listenable_worker_result_failure__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Failure", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Failure#hashCode()>
pub fn ListenableWorker_Result_Failure::hash_code(
  self : ListenableWorker_Result_Failure,
) -> Int32 {
  let value = m_listenable_worker_result_failure__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_listenable_worker_result_failure__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Failure", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Failure#Failure()>
pub fn ListenableWorker_Result_Failure::new() -> ListenableWorker_Result_Failure {
  let made = m_listenable_worker_result_failure__new.invoke_new_0()
  match made {
    Some(obj) => ListenableWorker_Result_Failure::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result_Failure::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_listenable_worker_result_failure__new_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Failure", b"<init>", b"(Landroidx/work/Data;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Failure#Failure(androidx.work.Data)>
pub fn[T : IsData] ListenableWorker_Result_Failure::new_data(
  output_data : T,
) -> ListenableWorker_Result_Failure {
  let made = m_listenable_worker_result_failure__new_data.invoke_new_obj(
    output_data.as_data().as_jobject(),
  )
  match made {
    Some(obj) => ListenableWorker_Result_Failure::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result_Failure::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_listenable_worker_result_failure__output_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Failure", b"getOutputData", b"()Landroidx/work/Data;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Failure#getOutputData()>
pub fn ListenableWorker_Result_Failure::output_data(
  self : ListenableWorker_Result_Failure,
) -> Data {
  let value = m_listenable_worker_result_failure__output_data.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_listenable_worker_result_failure__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Failure", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Failure#toString()>
pub fn ListenableWorker_Result_Failure::to_string_(
  self : ListenableWorker_Result_Failure,
) -> String {
  let value = m_listenable_worker_result_failure__to_string_.invoke_string_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ListenableWorker_Result_Failure::cast(
  obj : T,
) -> ListenableWorker_Result_Failure? {
  @JniRuntime.cast(obj.as_jobject())
}
