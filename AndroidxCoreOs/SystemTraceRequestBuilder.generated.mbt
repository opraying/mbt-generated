///|
/// signature: Landroidx/core/os/ProfilingRequestBuilder<Landroidx/core/os/SystemTraceRequestBuilder;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/SystemTraceRequestBuilder>
/// java: androidx.core.os.SystemTraceRequestBuilder
pub struct SystemTraceRequestBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SystemTraceRequestBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SystemTraceRequestBuilder with fn from_jobject(
  obj,
) {
  SystemTraceRequestBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for SystemTraceRequestBuilder with fn static_class_name() {
  Some(b"androidx/core/os/SystemTraceRequestBuilder")
}

///|
pub impl Eq for SystemTraceRequestBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SystemTraceRequestBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SystemTraceRequestBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SystemTraceRequestBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SystemTraceRequestBuilder with Eq::{equal, not_equal}

///|
pub extend SystemTraceRequestBuilder with Hash::{hash_combine, hash}

///|
pub extend SystemTraceRequestBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for SystemTraceRequestBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SystemTraceRequestBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SystemTraceRequestBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsSystemTraceRequestBuilder {
  fn as_system_trace_request_builder(Self) -> SystemTraceRequestBuilder
}

///|
pub impl IsSystemTraceRequestBuilder for SystemTraceRequestBuilder with fn as_system_trace_request_builder(
  self,
) {
  self
}

///|
pub extend SystemTraceRequestBuilder with IsSystemTraceRequestBuilder::{
  as_system_trace_request_builder,
}

///|
pub impl IsProfilingRequestBuilder for SystemTraceRequestBuilder with fn as_profiling_request_builder(
  self,
) {
  ProfilingRequestBuilder::from_jobject(self.0)
}

///|
pub extend SystemTraceRequestBuilder with IsProfilingRequestBuilder::{
  as_profiling_request_builder,
}

///|
pub impl @JavaLang.IsObject for SystemTraceRequestBuilder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SystemTraceRequestBuilder with @JavaLang.IsObject::{as_object}

///|
let m_system_trace_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/SystemTraceRequestBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/SystemTraceRequestBuilder#SystemTraceRequestBuilder()>
pub fn SystemTraceRequestBuilder::new() -> SystemTraceRequestBuilder {
  let made = m_system_trace_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => SystemTraceRequestBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SystemTraceRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_system_trace_request_builder__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/SystemTraceRequestBuilder", b"getParams", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/SystemTraceRequestBuilder#getParams()>
pub fn SystemTraceRequestBuilder::params(
  self : SystemTraceRequestBuilder,
) -> @AndroidOs.Bundle {
  let value = m_system_trace_request_builder__params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_system_trace_request_builder__profiling_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/SystemTraceRequestBuilder", b"getProfilingType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/SystemTraceRequestBuilder#getProfilingType()>
pub fn SystemTraceRequestBuilder::profiling_type(
  self : SystemTraceRequestBuilder,
) -> Int32 {
  let value = m_system_trace_request_builder__profiling_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_system_trace_request_builder__set_buffer_fill_policy : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/SystemTraceRequestBuilder", b"setBufferFillPolicy", b"(Landroidx/core/os/BufferFillPolicy;)Landroidx/core/os/SystemTraceRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/SystemTraceRequestBuilder#setBufferFillPolicy(androidx.core.os.BufferFillPolicy)>
pub fn[T : IsBufferFillPolicy] SystemTraceRequestBuilder::set_buffer_fill_policy(
  self : SystemTraceRequestBuilder,
  buffer_fill_policy : T,
) -> SystemTraceRequestBuilder {
  let value = m_system_trace_request_builder__set_buffer_fill_policy.invoke_obj_obj(
    self.0,
    buffer_fill_policy.as_buffer_fill_policy().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemTraceRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemTraceRequestBuilder::from_jobject(obj)
  }
}

///|
let m_system_trace_request_builder__set_buffer_size_kb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/SystemTraceRequestBuilder", b"setBufferSizeKb", b"(I)Landroidx/core/os/SystemTraceRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/SystemTraceRequestBuilder#setBufferSizeKb(int)>
pub fn SystemTraceRequestBuilder::set_buffer_size_kb(
  self : SystemTraceRequestBuilder,
  buffer_size_kb : Int32,
) -> SystemTraceRequestBuilder {
  let value = m_system_trace_request_builder__set_buffer_size_kb.invoke_obj_i32(
    self.0,
    buffer_size_kb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemTraceRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemTraceRequestBuilder::from_jobject(obj)
  }
}

///|
let m_system_trace_request_builder__set_duration_ms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/SystemTraceRequestBuilder", b"setDurationMs", b"(I)Landroidx/core/os/SystemTraceRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/SystemTraceRequestBuilder#setDurationMs(int)>
pub fn SystemTraceRequestBuilder::set_duration_ms(
  self : SystemTraceRequestBuilder,
  duration_ms : Int32,
) -> SystemTraceRequestBuilder {
  let value = m_system_trace_request_builder__set_duration_ms.invoke_obj_i32(
    self.0,
    duration_ms,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemTraceRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemTraceRequestBuilder::from_jobject(obj)
  }
}

///|
let m_system_trace_request_builder__this : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/SystemTraceRequestBuilder", b"getThis", b"()Landroidx/core/os/SystemTraceRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/SystemTraceRequestBuilder#getThis()>
pub fn SystemTraceRequestBuilder::this(
  self : SystemTraceRequestBuilder,
) -> SystemTraceRequestBuilder {
  let value = m_system_trace_request_builder__this.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemTraceRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemTraceRequestBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SystemTraceRequestBuilder::cast(
  obj : T,
) -> SystemTraceRequestBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#setTag(java.lang.String)>
pub fn SystemTraceRequestBuilder::set_tag(
  self : SystemTraceRequestBuilder,
  tag : String,
) -> SystemTraceRequestBuilder {
  let super_ : ProfilingRequestBuilder[SystemTraceRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.set_tag(tag)
}

///|
/// signature: (Landroid/os/CancellationSignal;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#setCancellationSignal(android.os.CancellationSignal)>
pub fn[T : @AndroidOs.IsCancellationSignal] SystemTraceRequestBuilder::set_cancellation_signal(
  self : SystemTraceRequestBuilder,
  cancellation_signal : T,
) -> SystemTraceRequestBuilder {
  let super_ : ProfilingRequestBuilder[SystemTraceRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.set_cancellation_signal(cancellation_signal)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#build()>
pub fn SystemTraceRequestBuilder::build(
  self : SystemTraceRequestBuilder,
) -> ProfilingRequest {
  let super_ : ProfilingRequestBuilder[SystemTraceRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.build()
}
