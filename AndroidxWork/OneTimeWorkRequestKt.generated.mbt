///|
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequestKt>
/// java: androidx.work.OneTimeWorkRequestKt
pub struct OneTimeWorkRequestKt(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequestKt with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequestKt with fn from_jobject(
  obj,
) {
  OneTimeWorkRequestKt(obj)
}

///|
pub impl @JniRuntime.JavaObject for OneTimeWorkRequestKt with fn static_class_name() {
  Some(b"androidx/work/OneTimeWorkRequestKt")
}

///|
pub impl Eq for OneTimeWorkRequestKt with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OneTimeWorkRequestKt with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OneTimeWorkRequestKt with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OneTimeWorkRequestKt with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OneTimeWorkRequestKt with Eq::{equal, not_equal}

///|
pub extend OneTimeWorkRequestKt with Hash::{hash_combine, hash}

///|
pub extend OneTimeWorkRequestKt with Show::{output, to_string}

///|
pub impl @debug.Debug for OneTimeWorkRequestKt with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OneTimeWorkRequestKt",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OneTimeWorkRequestKt with @debug.Debug::{to_repr}

///|
pub(open) trait IsOneTimeWorkRequestKt {
  fn as_one_time_work_request_kt(Self) -> OneTimeWorkRequestKt
}

///|
pub impl IsOneTimeWorkRequestKt for OneTimeWorkRequestKt with fn as_one_time_work_request_kt(
  self,
) {
  self
}

///|
pub extend OneTimeWorkRequestKt with IsOneTimeWorkRequestKt::{
  as_one_time_work_request_kt,
}

///|
pub impl @JavaLang.IsObject for OneTimeWorkRequestKt with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OneTimeWorkRequestKt with @JavaLang.IsObject::{as_object}

///|
let m_one_time_work_request_kt__set_input_merger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/OneTimeWorkRequestKt", b"setInputMerger", b"(Landroidx/work/OneTimeWorkRequest$Builder;Lkotlin/reflect/KClass;)Landroidx/work/OneTimeWorkRequest$Builder;",
  true,
)

///|
/// signature: (Landroidx/work/OneTimeWorkRequest$Builder;Lkotlin/reflect/KClass<+Landroidx/work/InputMerger;>;)Landroidx/work/OneTimeWorkRequest$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/OneTimeWorkRequestKt#setInputMerger(androidx.work.OneTimeWorkRequest.Builder,%20kotlin.reflect.KClass)>
pub fn[T0 : IsOneTimeWorkRequest_Builder, T1 : @KotlinReflect.IsKClass] OneTimeWorkRequestKt::set_input_merger(
  receiver : T0,
  input_merger : T1,
) -> OneTimeWorkRequest_Builder {
  let args = m_one_time_work_request_kt__set_input_merger.borrow_args(2)
  let held0 = receiver.as_one_time_work_request_builder().as_jobject()
  args.set_obj(0, held0)
  let held1 = input_merger.as_k_class().as_jobject()
  args.set_obj(1, held1)
  let value = m_one_time_work_request_kt__set_input_merger.invoke_static_obj(
    args,
  )
  m_one_time_work_request_kt__set_input_merger.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      OneTimeWorkRequest_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => OneTimeWorkRequest_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] OneTimeWorkRequestKt::cast(
  obj : T,
) -> OneTimeWorkRequestKt? {
  @JniRuntime.cast(obj.as_jobject())
}
