///|
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest.Companion>
/// java: androidx.work.OneTimeWorkRequest$Companion
pub struct OneTimeWorkRequest_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequest_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequest_Companion with fn from_jobject(
  obj,
) {
  OneTimeWorkRequest_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequest_Companion with fn static_class_name() {
  Some(b"androidx/work/OneTimeWorkRequest$Companion")
}

///|
pub impl Eq for OneTimeWorkRequest_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OneTimeWorkRequest_Companion with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OneTimeWorkRequest_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OneTimeWorkRequest_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OneTimeWorkRequest_Companion with Eq::{equal, not_equal}

///|
pub extend OneTimeWorkRequest_Companion with Hash::{hash_combine, hash}

///|
pub extend OneTimeWorkRequest_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for OneTimeWorkRequest_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OneTimeWorkRequest_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OneTimeWorkRequest_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsOneTimeWorkRequest_Companion {
  fn as_one_time_work_request_companion(Self) -> OneTimeWorkRequest_Companion
}

///|
pub impl IsOneTimeWorkRequest_Companion for OneTimeWorkRequest_Companion with fn as_one_time_work_request_companion(
  self,
) {
  self
}

///|
pub extend OneTimeWorkRequest_Companion with IsOneTimeWorkRequest_Companion::{
  as_one_time_work_request_companion,
}

///|
pub impl @JavaLang.IsObject for OneTimeWorkRequest_Companion with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OneTimeWorkRequest_Companion with @JavaLang.IsObject::{as_object}

///|
let m_one_time_work_request_companion__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OneTimeWorkRequest$Companion", b"from", b"(Ljava/lang/Class;)Landroidx/work/OneTimeWorkRequest;",
  false,
)

///|
/// signature: (Ljava/lang/Class<+Landroidx/work/ListenableWorker;>;)Landroidx/work/OneTimeWorkRequest;
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest.Companion#from(java.lang.Class)>
pub fn[T : @JavaLang.IsClass] OneTimeWorkRequest_Companion::from(
  self : OneTimeWorkRequest_Companion,
  worker_class : T,
) -> OneTimeWorkRequest {
  let value = m_one_time_work_request_companion__from.invoke_obj_obj(
    self.0,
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
let m_one_time_work_request_companion__from_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OneTimeWorkRequest$Companion", b"from", b"(Ljava/util/List;)Ljava/util/List;",
  false,
)

///|
/// signature: (Ljava/util/List<+Ljava/lang/Class<+Landroidx/work/ListenableWorker;>;>;)Ljava/util/List<Landroidx/work/OneTimeWorkRequest;>;
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequest.Companion#from(java.util.List)>
pub fn[T : @JavaUtil.IsList] OneTimeWorkRequest_Companion::from_list(
  self : OneTimeWorkRequest_Companion,
  worker_classes : T,
) -> @JavaUtil.List[OneTimeWorkRequest] {
  let value = m_one_time_work_request_companion__from_list.invoke_obj_obj(
    self.0,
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
pub fn[T : @JniRuntime.JavaObject] OneTimeWorkRequest_Companion::cast(
  obj : T,
) -> OneTimeWorkRequest_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
