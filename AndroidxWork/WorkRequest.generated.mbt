///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest>
/// java: androidx.work.WorkRequest
pub struct WorkRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for WorkRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for WorkRequest with fn from_jobject(obj) {
  WorkRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for WorkRequest with fn static_class_name() {
  Some(b"androidx/work/WorkRequest")
}

///|
pub impl Eq for WorkRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for WorkRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for WorkRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend WorkRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend WorkRequest with Eq::{equal, not_equal}

///|
pub extend WorkRequest with Hash::{hash_combine, hash}

///|
pub extend WorkRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for WorkRequest with fn to_repr(self) {
  @debug.Repr::opaque_("WorkRequest", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend WorkRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsWorkRequest {
  fn as_work_request(Self) -> WorkRequest
}

///|
pub impl IsWorkRequest for WorkRequest with fn as_work_request(self) {
  self
}

///|
pub extend WorkRequest with IsWorkRequest::{as_work_request}

///|
pub impl @JavaLang.IsObject for WorkRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend WorkRequest with @JavaLang.IsObject::{as_object}

///|
let f_work_request__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/work/WorkRequest", b"Companion", b"Landroidx/work/WorkRequest$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#Companion>
pub fn WorkRequest::get_companion() -> WorkRequest_Companion {
  match f_work_request__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      WorkRequest_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => WorkRequest_Companion::from_jobject(obj)
  }
}

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#DEFAULT_BACKOFF_DELAY_MILLIS>
pub const WorkRequest_DEFAULT_BACKOFF_DELAY_MILLIS : Int64 = 30000L

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#MAX_BACKOFF_MILLIS>
pub const WorkRequest_MAX_BACKOFF_MILLIS : Int64 = 18000000L

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#MIN_BACKOFF_MILLIS>
pub const WorkRequest_MIN_BACKOFF_MILLIS : Int64 = 10000L

///|
let m_work_request__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest", b"getId", b"()Ljava/util/UUID;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getId()>
pub fn WorkRequest::id(self : WorkRequest) -> @JavaUtil.UUID {
  let value = m_work_request__id.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.UUID::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.UUID::from_jobject(obj)
  }
}

///|
let m_work_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest", b"<init>", b"(Ljava/util/UUID;Landroidx/work/impl/model/WorkSpec;Ljava/util/Set;)V",
  false,
)

///|
/// signature: (Ljava/util/UUID;Landroidx/work/impl/model/WorkSpec;Ljava/util/Set<Ljava/lang/String;>;)V
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#WorkRequest(java.util.UUID,%20androidx.work.impl.model.WorkSpec,%20java.util.Set)>
pub fn[
  T0 : @JavaUtil.IsUUID,
  T1 : @AndroidxWorkImplModel.IsWorkSpec,
  T2 : @JavaUtil.IsSet,
] WorkRequest::new(
  id : T0,
  work_spec : T1,
  tags : T2,
) -> WorkRequest {
  let args = m_work_request__new.borrow_args(3)
  let held0 = id.as_uuid().as_jobject()
  args.set_obj(0, held0)
  let held1 = work_spec.as_work_spec().as_jobject()
  args.set_obj(1, held1)
  let held2 = tags.as_set().as_jobject()
  args.set_obj(2, held2)
  let made = m_work_request__new.invoke_new(args)
  m_work_request__new.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => WorkRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      WorkRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_work_request__string_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest", b"getStringId", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getStringId()>
pub fn WorkRequest::string_id(self : WorkRequest) -> String {
  let value = m_work_request__string_id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_work_request__tags : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest", b"getTags", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getTags()>
pub fn WorkRequest::tags(
  self : WorkRequest,
) -> @JavaUtil.Set[@JavaLang.JString] {
  let value = m_work_request__tags.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_work_request__work_spec : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/WorkRequest", b"getWorkSpec", b"()Landroidx/work/impl/model/WorkSpec;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/WorkRequest#getWorkSpec()>
pub fn WorkRequest::work_spec(
  self : WorkRequest,
) -> @AndroidxWorkImplModel.WorkSpec {
  let value = m_work_request__work_spec.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWorkImplModel.WorkSpec::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidxWorkImplModel.WorkSpec::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] WorkRequest::cast(obj : T) -> WorkRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
