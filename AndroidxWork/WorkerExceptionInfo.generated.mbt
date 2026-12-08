///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerExceptionInfo>
/// java: androidx.work.WorkerExceptionInfo
pub struct WorkerExceptionInfo(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkerExceptionInfo with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkerExceptionInfo with fn from_jobject(
  obj,
) {
  WorkerExceptionInfo(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkerExceptionInfo with fn static_class_name() {
  Some(b"androidx/work/WorkerExceptionInfo")
}

///|
pub impl Eq for WorkerExceptionInfo with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkerExceptionInfo with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkerExceptionInfo with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkerExceptionInfo with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkerExceptionInfo with Eq::{equal, not_equal}

///|
pub extend WorkerExceptionInfo with Hash::{hash_combine, hash}

///|
pub extend WorkerExceptionInfo with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkerExceptionInfo with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkerExceptionInfo",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkerExceptionInfo with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkerExceptionInfo {
  fn as_worker_exception_info(Self) -> WorkerExceptionInfo
}

///|
pub impl IsWorkerExceptionInfo for WorkerExceptionInfo with fn as_worker_exception_info(
  self,
) {
  self
}

///|
pub extend WorkerExceptionInfo with IsWorkerExceptionInfo::{
  as_worker_exception_info,
}

///|
pub impl @JavaLang.IsObject for WorkerExceptionInfo with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkerExceptionInfo with @JavaLang.IsObject::{as_object}

///|
let m_worker_exception_info__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerExceptionInfo", b"<init>", b"(Ljava/lang/String;Landroidx/work/WorkerParameters;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerExceptionInfo#WorkerExceptionInfo(java.lang.String,%20androidx.work.WorkerParameters,%20java.lang.Throwable)>
pub fn[T1 : IsWorkerParameters, T2 : @JavaLang.IsThrowable] WorkerExceptionInfo::new(
  worker_class_name : String,
  worker_parameters : T1,
  throwable : T2,
) -> WorkerExceptionInfo {
  let args = m_worker_exception_info__new.borrow_args(3)
  args.set_string(0, worker_class_name)
  let held1 = worker_parameters.as_worker_parameters().as_jobject()
  args.set_obj(1, held1)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  let made = m_worker_exception_info__new.invoke_new(args)
  args.drop_locals()
  m_worker_exception_info__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => WorkerExceptionInfo::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkerExceptionInfo::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_worker_exception_info__throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerExceptionInfo", b"getThrowable", b"()Ljava/lang/Throwable;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerExceptionInfo#getThrowable()>
pub fn WorkerExceptionInfo::throwable(
  self : WorkerExceptionInfo,
) -> @JavaLang.Throwable {
  let value = m_worker_exception_info__throwable.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.Throwable::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.Throwable::from_jobject(obj)
  }
}

///|
let m_worker_exception_info__worker_class_name : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerExceptionInfo", b"getWorkerClassName", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerExceptionInfo#getWorkerClassName()>
pub fn WorkerExceptionInfo::worker_class_name(
  self : WorkerExceptionInfo,
) -> String {
  let value = m_worker_exception_info__worker_class_name.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_worker_exception_info__worker_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerExceptionInfo", b"getWorkerParameters", b"()Landroidx/work/WorkerParameters;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerExceptionInfo#getWorkerParameters()>
pub fn WorkerExceptionInfo::worker_parameters(
  self : WorkerExceptionInfo,
) -> WorkerParameters {
  let value = m_worker_exception_info__worker_parameters.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkerParameters::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkerParameters::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkerExceptionInfo::cast(
  obj : T,
) -> WorkerExceptionInfo? {
  @JniRuntime.cast(obj.as_jobject())
}
