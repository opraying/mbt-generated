///|
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest>
/// java: androidx.work.OneTimeWorkRequest
pub struct OneTimeWorkRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequest with fn from_jobject(obj) {
  OneTimeWorkRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequest with fn static_class_name() {
  Some(b"androidx/work/OneTimeWorkRequest")
}

///|
pub impl Eq for OneTimeWorkRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OneTimeWorkRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OneTimeWorkRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OneTimeWorkRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OneTimeWorkRequest with Eq::{equal, not_equal}

///|
pub extend OneTimeWorkRequest with Hash::{hash_combine, hash}

///|
pub extend OneTimeWorkRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for OneTimeWorkRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OneTimeWorkRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OneTimeWorkRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsOneTimeWorkRequest {
  fn as_one_time_work_request(Self) -> OneTimeWorkRequest
}

///|
pub impl IsOneTimeWorkRequest for OneTimeWorkRequest with fn as_one_time_work_request(
  self,
) {
  self
}

///|
pub extend OneTimeWorkRequest with IsOneTimeWorkRequest::{
  as_one_time_work_request,
}

///|
pub impl IsWorkRequest for OneTimeWorkRequest with fn as_work_request(self) {
  WorkRequest::from_jobject(self.0)
}

///|
pub extend OneTimeWorkRequest with IsWorkRequest::{as_work_request}

///|
pub impl @JavaLang.IsObject for OneTimeWorkRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OneTimeWorkRequest with @JavaLang.IsObject::{as_object}

///|
let f_one_time_work_request__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/OneTimeWorkRequest", b"Companion", b"Landroidx/work/OneTimeWorkRequest$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest#Companion>
pub fn OneTimeWorkRequest::get_companion() -> OneTimeWorkRequest_Companion {
  match f_one_time_work_request__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      OneTimeWorkRequest_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OneTimeWorkRequest_Companion::from_jobject(obj)
  }
}

///|
let m_one_time_work_request__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OneTimeWorkRequest", b"from", b"(Ljava/lang/Class;)Landroidx/work/OneTimeWorkRequest;",
  true,
)

///|
/// signature: (Ljava/lang/Class<+Landroidx/work/ListenableWorker;>;)Landroidx/work/OneTimeWorkRequest;
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest#from(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] OneTimeWorkRequest::from(
  worker_class : T,
) -> OneTimeWorkRequest {
  let value = m_one_time_work_request__from.invoke_static_obj_obj(
    worker_class.as_class().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      OneTimeWorkRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OneTimeWorkRequest::from_jobject(obj)
  }
}

///|
let m_one_time_work_request__from_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OneTimeWorkRequest", b"from", b"(Ljava/util/List;)Ljava/util/List;",
  true,
)

///|
/// signature: (Ljava/util/List<+Ljava/lang/Class<+Landroidx/work/ListenableWorker;>;>;)Ljava/util/List<Landroidx/work/OneTimeWorkRequest;>;
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest#from(java.util.List)>
pub fn[T : @JavaUtil.IsList] OneTimeWorkRequest::from_list(
  worker_classes : T,
) -> @JavaUtil.List[OneTimeWorkRequest] {
  let value = m_one_time_work_request__from_list.invoke_static_obj_obj(
    worker_classes.as_list().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_one_time_work_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OneTimeWorkRequest", b"<init>", b"(Landroidx/work/OneTimeWorkRequest$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest#OneTimeWorkRequest(androidx.work.OneTimeWorkRequest.Builder)>
pub fn[T : IsOneTimeWorkRequest_Builder] OneTimeWorkRequest::new(
  builder : T,
) -> OneTimeWorkRequest {
  let made = m_one_time_work_request__new.invoke_new_obj(
    builder.as_one_time_work_request_builder().as_jobject(),
  )
  match made {
    Some(obj) => OneTimeWorkRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OneTimeWorkRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OneTimeWorkRequest::cast(
  obj : T,
) -> OneTimeWorkRequest? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getId()>
pub fn OneTimeWorkRequest::id(self : OneTimeWorkRequest) -> @JavaUtil.UUID {
  self.as_work_request().id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getWorkSpec()>
pub fn OneTimeWorkRequest::work_spec(
  self : OneTimeWorkRequest,
) -> @AndroidxWorkImplModel.WorkSpec {
  self.as_work_request().work_spec()
}

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getTags()>
pub fn OneTimeWorkRequest::tags(
  self : OneTimeWorkRequest,
) -> @JavaUtil.Set[@JavaLang.JString] {
  self.as_work_request().tags()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getStringId()>
pub fn OneTimeWorkRequest::string_id(self : OneTimeWorkRequest) -> String {
  self.as_work_request().string_id()
}
