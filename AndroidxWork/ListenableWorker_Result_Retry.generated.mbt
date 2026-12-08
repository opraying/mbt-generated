///|
/// Used to indicate that the work encountered a transient failure and should be retried with backoff specified in `WorkRequest.Builder#setBackoffCriteria(BackoffPolicy, long, TimeUnit)`.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Retry>
/// java: androidx.work.ListenableWorker$Result$Retry
pub struct ListenableWorker_Result_Retry(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result_Retry with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result_Retry with fn from_jobject(
  obj,
) {
  ListenableWorker_Result_Retry(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result_Retry with fn static_class_name() {
  Some(b"androidx/work/ListenableWorker$Result$Retry")
}

///|
pub impl Eq for ListenableWorker_Result_Retry with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListenableWorker_Result_Retry with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListenableWorker_Result_Retry with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListenableWorker_Result_Retry with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListenableWorker_Result_Retry with Eq::{equal, not_equal}

///|
pub extend ListenableWorker_Result_Retry with Hash::{hash_combine, hash}

///|
pub extend ListenableWorker_Result_Retry with Show::{output, to_string}

///|
pub impl @debug.Debug for ListenableWorker_Result_Retry with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListenableWorker_Result_Retry",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListenableWorker_Result_Retry with @debug.Debug::{to_repr}

///|
pub(open) trait IsListenableWorker_Result_Retry {
  fn as_listenable_worker_result_retry(Self) -> ListenableWorker_Result_Retry
}

///|
pub impl IsListenableWorker_Result_Retry for ListenableWorker_Result_Retry with fn as_listenable_worker_result_retry(
  self,
) {
  self
}

///|
pub extend ListenableWorker_Result_Retry with IsListenableWorker_Result_Retry::{
  as_listenable_worker_result_retry,
}

///|
pub impl IsListenableWorker_Result for ListenableWorker_Result_Retry with fn as_listenable_worker_result(
  self,
) {
  ListenableWorker_Result::from_jobject(self.0)
}

///|
pub extend ListenableWorker_Result_Retry with IsListenableWorker_Result::{
  as_listenable_worker_result,
}

///|
pub impl @JavaLang.IsObject for ListenableWorker_Result_Retry with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListenableWorker_Result_Retry with @JavaLang.IsObject::{as_object}

///|
let m_listenable_worker_result_retry__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Retry", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Retry#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListenableWorker_Result_Retry::equals(
  self : ListenableWorker_Result_Retry,
  o : T,
) -> Bool {
  let value = m_listenable_worker_result_retry__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_listenable_worker_result_retry__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Retry", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Retry#hashCode()>
pub fn ListenableWorker_Result_Retry::hash_code(
  self : ListenableWorker_Result_Retry,
) -> Int32 {
  let value = m_listenable_worker_result_retry__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_listenable_worker_result_retry__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Retry", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Retry#Retry()>
pub fn ListenableWorker_Result_Retry::new() -> ListenableWorker_Result_Retry {
  let made = m_listenable_worker_result_retry__new.invoke_new_0()
  match made {
    Some(obj) => ListenableWorker_Result_Retry::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result_Retry::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_listenable_worker_result_retry__output_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Retry", b"getOutputData", b"()Landroidx/work/Data;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Retry#getOutputData()>
pub fn ListenableWorker_Result_Retry::output_data(
  self : ListenableWorker_Result_Retry,
) -> Data {
  let value = m_listenable_worker_result_retry__output_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_listenable_worker_result_retry__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Retry", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Retry#toString()>
pub fn ListenableWorker_Result_Retry::to_string_(
  self : ListenableWorker_Result_Retry,
) -> String {
  let value = m_listenable_worker_result_retry__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ListenableWorker_Result_Retry::cast(
  obj : T,
) -> ListenableWorker_Result_Retry? {
  @JniRuntime.cast(obj.as_jobject())
}
