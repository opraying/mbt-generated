///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequest>
/// java: androidx.core.os.ProfilingRequest
pub struct ProfilingRequest(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ProfilingRequest with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ProfilingRequest with fn from_jobject(obj) {
  ProfilingRequest(obj)
}

///|
pub impl @JniRuntime.JavaObject for ProfilingRequest with fn static_class_name() {
  Some(b"androidx/core/os/ProfilingRequest")
}

///|
pub impl Eq for ProfilingRequest with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ProfilingRequest with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ProfilingRequest with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProfilingRequest with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProfilingRequest with Eq::{equal, not_equal}

///|
pub extend ProfilingRequest with Hash::{hash_combine, hash}

///|
pub extend ProfilingRequest with Show::{output, to_string}

///|
pub impl @debug.Debug for ProfilingRequest with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProfilingRequest",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProfilingRequest with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfilingRequest {
  fn as_profiling_request(Self) -> ProfilingRequest
}

///|
pub impl IsProfilingRequest for ProfilingRequest with fn as_profiling_request(
  self,
) {
  self
}

///|
pub extend ProfilingRequest with IsProfilingRequest::{as_profiling_request}

///|
pub impl @JavaLang.IsObject for ProfilingRequest with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProfilingRequest with @JavaLang.IsObject::{as_object}

///|
let m_profiling_request__cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequest", b"getCancellationSignal", b"()Landroid/os/CancellationSignal;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequest#getCancellationSignal()>
pub fn ProfilingRequest::cancellation_signal(
  self : ProfilingRequest,
) -> @AndroidOs.CancellationSignal? {
  let value = m_profiling_request__cancellation_signal.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@AndroidOs.CancellationSignal::from_jobject(obj))
  }
}

///|
let m_profiling_request__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequest", b"<init>", b"(ILandroid/os/Bundle;Ljava/lang/String;Landroid/os/CancellationSignal;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequest#ProfilingRequest(int,%20android.os.Bundle,%20java.lang.String,%20android.os.CancellationSignal)>
pub fn[T1 : @AndroidOs.IsBundle, T3 : @AndroidOs.IsCancellationSignal] ProfilingRequest::new(
  profiling_type : Int32,
  params : T1,
  tag : String?,
  cancellation_signal : T3?,
) -> ProfilingRequest {
  let args = m_profiling_request__new.borrow_args(4)
  args.set_i32(0, profiling_type)
  let held1 = params.as_bundle().as_jobject()
  args.set_obj(1, held1)
  args.set_string_opt(2, tag)
  let held3 = match cancellation_signal {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_cancellation_signal().as_jobject()
  }
  args.set_obj(3, held3)
  let made = m_profiling_request__new.invoke_new(args)
  args.drop_locals()
  m_profiling_request__new.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held3)
  match made {
    Some(obj) => ProfilingRequest::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProfilingRequest::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_profiling_request__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequest", b"getParams", b"()Landroid/os/Bundle;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequest#getParams()>
pub fn ProfilingRequest::params(self : ProfilingRequest) -> @AndroidOs.Bundle {
  let value = m_profiling_request__params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_profiling_request__profiling_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequest", b"getProfilingType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequest#getProfilingType()>
pub fn ProfilingRequest::profiling_type(self : ProfilingRequest) -> Int32 {
  let value = m_profiling_request__profiling_type.invoke_i32_0(self.0)
  value
}

///|
let m_profiling_request__tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequest", b"getTag", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequest#getTag()>
pub fn ProfilingRequest::tag(self : ProfilingRequest) -> String? {
  let value = m_profiling_request__tag.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ProfilingRequest::cast(
  obj : T,
) -> ProfilingRequest? {
  @JniRuntime.cast(obj.as_jobject())
}
