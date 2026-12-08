///|
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest>
/// java: androidx.work.PeriodicWorkRequest
pub struct PeriodicWorkRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PeriodicWorkRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PeriodicWorkRequest with fn from_jobject(
  obj,
) {
  PeriodicWorkRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for PeriodicWorkRequest with fn static_class_name() {
  Some(b"androidx/work/PeriodicWorkRequest")
}

///|
pub impl Eq for PeriodicWorkRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PeriodicWorkRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PeriodicWorkRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PeriodicWorkRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PeriodicWorkRequest with Eq::{equal, not_equal}

///|
pub extend PeriodicWorkRequest with Hash::{hash_combine, hash}

///|
pub extend PeriodicWorkRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for PeriodicWorkRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PeriodicWorkRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PeriodicWorkRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsPeriodicWorkRequest {
  fn as_periodic_work_request(Self) -> PeriodicWorkRequest
}

///|
pub impl IsPeriodicWorkRequest for PeriodicWorkRequest with fn as_periodic_work_request(
  self,
) {
  self
}

///|
pub extend PeriodicWorkRequest with IsPeriodicWorkRequest::{
  as_periodic_work_request,
}

///|
pub impl IsWorkRequest for PeriodicWorkRequest with fn as_work_request(self) {
  WorkRequest::from_jobject(self.0)
}

///|
pub extend PeriodicWorkRequest with IsWorkRequest::{as_work_request}

///|
pub impl @JavaLang.IsObject for PeriodicWorkRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PeriodicWorkRequest with @JavaLang.IsObject::{as_object}

///|
let f_periodic_work_request__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/PeriodicWorkRequest", b"Companion", b"Landroidx/work/PeriodicWorkRequest$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest#Companion>
pub fn PeriodicWorkRequest::get_companion() -> PeriodicWorkRequest_Companion {
  match f_periodic_work_request__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => PeriodicWorkRequest_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest#MIN_PERIODIC_FLEX_MILLIS>
pub const PeriodicWorkRequest_MIN_PERIODIC_FLEX_MILLIS : Int64 = 300000L

///|
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest#MIN_PERIODIC_INTERVAL_MILLIS>
pub const PeriodicWorkRequest_MIN_PERIODIC_INTERVAL_MILLIS : Int64 = 900000L

///|
let m_periodic_work_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/PeriodicWorkRequest", b"<init>", b"(Landroidx/work/PeriodicWorkRequest$Builder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/PeriodicWorkRequest#PeriodicWorkRequest(androidx.work.PeriodicWorkRequest.Builder)>
pub fn[T : IsPeriodicWorkRequest_Builder] PeriodicWorkRequest::new(
  builder : T,
) -> PeriodicWorkRequest {
  let made = m_periodic_work_request__new.invoke_new_obj(
    builder.as_periodic_work_request_builder().as_jobject(),
  )
  match made {
    Some(obj) => PeriodicWorkRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PeriodicWorkRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] PeriodicWorkRequest::cast(
  obj : T,
) -> PeriodicWorkRequest? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getId()>
pub fn PeriodicWorkRequest::id(self : PeriodicWorkRequest) -> @JavaUtil.UUID {
  self.as_work_request().id()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getWorkSpec()>
pub fn PeriodicWorkRequest::work_spec(
  self : PeriodicWorkRequest,
) -> @AndroidxWorkImplModel.WorkSpec {
  self.as_work_request().work_spec()
}

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getTags()>
pub fn PeriodicWorkRequest::tags(
  self : PeriodicWorkRequest,
) -> @JavaUtil.Set[@JavaLang.JString] {
  self.as_work_request().tags()
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getStringId()>
pub fn PeriodicWorkRequest::string_id(self : PeriodicWorkRequest) -> String {
  self.as_work_request().string_id()
}
