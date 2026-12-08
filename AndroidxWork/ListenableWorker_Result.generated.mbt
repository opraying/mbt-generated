///|
/// The result of a `ListenableWorker`'s computation.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result>
/// java: androidx.work.ListenableWorker$Result
pub struct ListenableWorker_Result(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result with fn from_jobject(
  obj,
) {
  ListenableWorker_Result(obj)
}

///|
pub impl @JniRuntime.JavaObject for ListenableWorker_Result with fn static_class_name() {
  Some(b"androidx/work/ListenableWorker$Result")
}

///|
pub impl Eq for ListenableWorker_Result with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ListenableWorker_Result with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ListenableWorker_Result with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ListenableWorker_Result with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ListenableWorker_Result with Eq::{equal, not_equal}

///|
pub extend ListenableWorker_Result with Hash::{hash_combine, hash}

///|
pub extend ListenableWorker_Result with Show::{output, to_string}

///|
pub impl @debug.Debug for ListenableWorker_Result with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ListenableWorker_Result",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ListenableWorker_Result with @debug.Debug::{to_repr}

///|
pub(open) trait IsListenableWorker_Result {
  fn as_listenable_worker_result(Self) -> ListenableWorker_Result
}

///|
pub impl IsListenableWorker_Result for ListenableWorker_Result with fn as_listenable_worker_result(
  self,
) {
  self
}

///|
pub extend ListenableWorker_Result with IsListenableWorker_Result::{
  as_listenable_worker_result,
}

///|
pub impl @JavaLang.IsObject for ListenableWorker_Result with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ListenableWorker_Result with @JavaLang.IsObject::{as_object}

///|
let m_listenable_worker_result__failure : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result", b"failure", b"()Landroidx/work/ListenableWorker$Result;",
  true,
)

///|
/// Returns an instance of `Result` that can be used to indicate that the work completed with a permanent failure.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result#failure()>
pub fn ListenableWorker_Result::failure() -> ListenableWorker_Result {
  let value = m_listenable_worker_result__failure.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListenableWorker_Result::from_jobject(obj)
  }
}

///|
let m_listenable_worker_result__failure_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result", b"failure", b"(Landroidx/work/Data;)Landroidx/work/ListenableWorker$Result;",
  true,
)

///|
/// Returns an instance of `Result` that can be used to indicate that the work completed with a permanent failure.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result#failure(androidx.work.Data)>
pub fn[T : IsData] ListenableWorker_Result::failure_data(
  output_data : T,
) -> ListenableWorker_Result {
  let value = m_listenable_worker_result__failure_data.invoke_static_obj_obj(
    output_data.as_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListenableWorker_Result::from_jobject(obj)
  }
}

///|
let m_listenable_worker_result__output_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result", b"getOutputData", b"()Landroidx/work/Data;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result#getOutputData()>
pub fn ListenableWorker_Result::output_data(
  self : ListenableWorker_Result,
) -> Data {
  let value = m_listenable_worker_result__output_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_listenable_worker_result__retry : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result", b"retry", b"()Landroidx/work/ListenableWorker$Result;",
  true,
)

///|
/// Returns an instance of `Result` that can be used to indicate that the work encountered a transient failure and should be retried with backoff specified in `WorkRequest.Builder#setBackoffCriteria(BackoffPolicy, long, Time`.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result#retry()>
pub fn ListenableWorker_Result::retry() -> ListenableWorker_Result {
  let value = m_listenable_worker_result__retry.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListenableWorker_Result::from_jobject(obj)
  }
}

///|
let m_listenable_worker_result__success : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result", b"success", b"()Landroidx/work/ListenableWorker$Result;",
  true,
)

///|
/// Returns an instance of `Result` that can be used to indicate that the work completed successfully.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result#success()>
pub fn ListenableWorker_Result::success() -> ListenableWorker_Result {
  let value = m_listenable_worker_result__success.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListenableWorker_Result::from_jobject(obj)
  }
}

///|
let m_listenable_worker_result__success_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/ListenableWorker$Result", b"success", b"(Landroidx/work/Data;)Landroidx/work/ListenableWorker$Result;",
  true,
)

///|
/// Returns an instance of `Result` that can be used to indicate that the work completed successfully.
/// Docs: <https://developer.android.com/reference/androidx/work/ListenableWorker.Result#success(androidx.work.Data)>
pub fn[T : IsData] ListenableWorker_Result::success_data(
  output_data : T,
) -> ListenableWorker_Result {
  let value = m_listenable_worker_result__success_data.invoke_static_obj_obj(
    output_data.as_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ListenableWorker_Result::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ListenableWorker_Result::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ListenableWorker_Result::cast(
  obj : T,
) -> ListenableWorker_Result? {
  @JniRuntime.cast(obj.as_jobject())
}
