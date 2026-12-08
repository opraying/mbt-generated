///|
/// Used to indicate that the work completed successfully.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Success>
/// java: androidx.work.ListenableWorker$Result$Success
pub struct ListenableWorker_Result_Success(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result_Success with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result_Success with fn from_jobject(
  obj,
) {
  ListenableWorker_Result_Success(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result_Success with fn static_class_name() {
  Some(b"androidx/work/ListenableWorker$Result$Success")
}

///|
pub impl Eq for ListenableWorker_Result_Success with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListenableWorker_Result_Success with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListenableWorker_Result_Success with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListenableWorker_Result_Success with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListenableWorker_Result_Success with Eq::{equal, not_equal}

///|
pub extend ListenableWorker_Result_Success with Hash::{hash_combine, hash}

///|
pub extend ListenableWorker_Result_Success with Show::{output, to_string}

///|
pub impl @debug.Debug for ListenableWorker_Result_Success with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListenableWorker_Result_Success",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListenableWorker_Result_Success with @debug.Debug::{to_repr}

///|
pub(open) trait IsListenableWorker_Result_Success {
  fn as_listenable_worker_result_success(Self) -> ListenableWorker_Result_Success
}

///|
pub impl IsListenableWorker_Result_Success for ListenableWorker_Result_Success with fn as_listenable_worker_result_success(
  self,
) {
  self
}

///|
pub extend ListenableWorker_Result_Success with IsListenableWorker_Result_Success::{
  as_listenable_worker_result_success,
}

///|
pub impl IsListenableWorker_Result for ListenableWorker_Result_Success with fn as_listenable_worker_result(
  self,
) {
  ListenableWorker_Result::from_jobject(self.0)
}

///|
pub extend ListenableWorker_Result_Success with IsListenableWorker_Result::{
  as_listenable_worker_result,
}

///|
pub impl @JavaLang.IsObject for ListenableWorker_Result_Success with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListenableWorker_Result_Success with @JavaLang.IsObject::{as_object}

///|
let m_listenable_worker_result_success__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Success", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Success#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] ListenableWorker_Result_Success::equals(
  self : ListenableWorker_Result_Success,
  o : T,
) -> Bool {
  let value = m_listenable_worker_result_success__equals.invoke_bool_obj(
    self.0,
    o.as_object().as_jobject(),
  )
  value
}

///|
let m_listenable_worker_result_success__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Success", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Success#hashCode()>
pub fn ListenableWorker_Result_Success::hash_code(
  self : ListenableWorker_Result_Success,
) -> Int32 {
  let value = m_listenable_worker_result_success__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_listenable_worker_result_success__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Success", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Success#Success()>
pub fn ListenableWorker_Result_Success::new() -> ListenableWorker_Result_Success {
  let made = m_listenable_worker_result_success__new.invoke_new_0()
  match made {
    Some(obj) => ListenableWorker_Result_Success::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result_Success::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_listenable_worker_result_success__new_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Success", b"<init>", b"(Landroidx/work/Data;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Success#Success(androidx.work.Data)>
pub fn[T : IsData] ListenableWorker_Result_Success::new_data(
  output_data : T,
) -> ListenableWorker_Result_Success {
  let made = m_listenable_worker_result_success__new_data.invoke_new_obj(
    output_data.as_data().as_jobject(),
  )
  match made {
    Some(obj) => ListenableWorker_Result_Success::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result_Success::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_listenable_worker_result_success__output_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Success", b"getOutputData", b"()Landroidx/work/Data;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Success#getOutputData()>
pub fn ListenableWorker_Result_Success::output_data(
  self : ListenableWorker_Result_Success,
) -> Data {
  let value = m_listenable_worker_result_success__output_data.invoke_obj_0(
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
let m_listenable_worker_result_success__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result$Success", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result.Success#toString()>
pub fn ListenableWorker_Result_Success::to_string_(
  self : ListenableWorker_Result_Success,
) -> String {
  let value = m_listenable_worker_result_success__to_string_.invoke_string_0(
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
pub fn[T : @JniRuntime.JavaObject] ListenableWorker_Result_Success::cast(
  obj : T,
) -> ListenableWorker_Result_Success? {
  @JniRuntime.cast(obj.as_jobject())
}
