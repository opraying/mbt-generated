///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParametersExtensions>
/// java: androidx.work.WorkerParametersExtensions
pub struct WorkerParametersExtensions(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkerParametersExtensions with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkerParametersExtensions with fn from_jobject(
  obj,
) {
  WorkerParametersExtensions(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkerParametersExtensions with fn static_class_name() {
  Some(b"androidx/work/WorkerParametersExtensions")
}

///|
pub impl Eq for WorkerParametersExtensions with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkerParametersExtensions with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkerParametersExtensions with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkerParametersExtensions with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkerParametersExtensions with Eq::{equal, not_equal}

///|
pub extend WorkerParametersExtensions with Hash::{hash_combine, hash}

///|
pub extend WorkerParametersExtensions with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkerParametersExtensions with fn to_repr(self) {
  @debug.Repr::opaque_(
    "WorkerParametersExtensions",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend WorkerParametersExtensions with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkerParametersExtensions {
  fn as_worker_parameters_extensions(Self) -> WorkerParametersExtensions
}

///|
pub impl IsWorkerParametersExtensions for WorkerParametersExtensions with fn as_worker_parameters_extensions(
  self,
) {
  self
}

///|
pub extend WorkerParametersExtensions with IsWorkerParametersExtensions::{
  as_worker_parameters_extensions,
}

///|
pub impl @JavaLang.IsObject for WorkerParametersExtensions with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkerParametersExtensions with @JavaLang.IsObject::{as_object}

///|
let m_worker_parameters_extensions__build_delegated_remote_request_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParametersExtensions", b"buildDelegatedRemoteRequestData",
  b"(Ljava/lang/String;Landroid/content/ComponentName;Landroidx/work/Data;)Landroidx/work/Data;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParametersExtensions#buildDelegatedRemoteRequestData(java.lang.String,%20android.content.ComponentName,%20androidx.work.Data)>
pub fn[T1 : @AndroidContent.IsComponentName, T2 : IsData] WorkerParametersExtensions::build_delegated_remote_request_data(
  delegated_worker_name : String,
  component_name : T1,
  input_data : T2,
) -> Data {
  let args = m_worker_parameters_extensions__build_delegated_remote_request_data.borrow_args(
    3,
  )
  args.set_string(0, delegated_worker_name)
  let held1 = component_name.as_component_name().as_jobject()
  args.set_obj(1, held1)
  let held2 = input_data.as_data().as_jobject()
  args.set_obj(2, held2)
  let value = m_worker_parameters_extensions__build_delegated_remote_request_data.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_worker_parameters_extensions__build_delegated_remote_request_data.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_worker_parameters_extensions__is_remote_work_request : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParametersExtensions", b"isRemoteWorkRequest", b"(Landroidx/work/Data;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParametersExtensions#isRemoteWorkRequest(androidx.work.Data)>
pub fn[T : IsData] WorkerParametersExtensions::is_remote_work_request(
  receiver : T,
) -> Bool {
  let value = m_worker_parameters_extensions__is_remote_work_request.invoke_static_bool_obj(
    receiver.as_data().as_jobject(),
  )
  value
}

///|
let m_worker_parameters_extensions__is_remote_work_request_worker_parameters : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParametersExtensions", b"isRemoteWorkRequest", b"(Landroidx/work/WorkerParameters;)Z",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParametersExtensions#isRemoteWorkRequest(androidx.work.WorkerParameters)>
pub fn[T : IsWorkerParameters] WorkerParametersExtensions::is_remote_work_request_worker_parameters(
  receiver : T,
) -> Bool {
  let value = m_worker_parameters_extensions__is_remote_work_request_worker_parameters.invoke_static_bool_obj(
    receiver.as_worker_parameters().as_jobject(),
  )
  value
}

///|
let m_worker_parameters_extensions__using_remote_service : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkerParametersExtensions", b"usingRemoteService", b"(Landroidx/work/WorkerParameters;Ljava/lang/String;Landroid/content/ComponentName;)Landroidx/work/WorkerParameters;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkerParametersExtensions#usingRemoteService(androidx.work.WorkerParameters,%20java.lang.String,%20android.content.ComponentName)>
pub fn[T0 : IsWorkerParameters, T2 : @AndroidContent.IsComponentName] WorkerParametersExtensions::using_remote_service(
  receiver : T0,
  worker_class_name : String,
  component_name : T2,
) -> WorkerParameters {
  let args = m_worker_parameters_extensions__using_remote_service.borrow_args(3)
  let held0 = receiver.as_worker_parameters().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, worker_class_name)
  let held2 = component_name.as_component_name().as_jobject()
  args.set_obj(2, held2)
  let value = m_worker_parameters_extensions__using_remote_service.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_worker_parameters_extensions__using_remote_service.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      WorkerParameters::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkerParameters::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkerParametersExtensions::cast(
  obj : T,
) -> WorkerParametersExtensions? {
  @JniRuntime.cast(obj.as_jobject())
}
