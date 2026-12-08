///|
/// signature: Landroidx/core/os/ProfilingRequestBuilder<Landroidx/core/os/StackSamplingRequestBuilder;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/StackSamplingRequestBuilder>
/// java: androidx.core.os.StackSamplingRequestBuilder
pub struct StackSamplingRequestBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StackSamplingRequestBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StackSamplingRequestBuilder with fn from_jobject(
  obj,
) {
  StackSamplingRequestBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for StackSamplingRequestBuilder with fn static_class_name() {
  Some(b"androidx/core/os/StackSamplingRequestBuilder")
}

///|
pub impl Eq for StackSamplingRequestBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StackSamplingRequestBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StackSamplingRequestBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StackSamplingRequestBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StackSamplingRequestBuilder with Eq::{equal, not_equal}

///|
pub extend StackSamplingRequestBuilder with Hash::{hash_combine, hash}

///|
pub extend StackSamplingRequestBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for StackSamplingRequestBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StackSamplingRequestBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StackSamplingRequestBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsStackSamplingRequestBuilder {
  fn as_stack_sampling_request_builder(Self) -> StackSamplingRequestBuilder
}

///|
pub impl IsStackSamplingRequestBuilder for StackSamplingRequestBuilder with fn as_stack_sampling_request_builder(
  self,
) {
  self
}

///|
pub extend StackSamplingRequestBuilder with IsStackSamplingRequestBuilder::{
  as_stack_sampling_request_builder,
}

///|
pub impl IsProfilingRequestBuilder for StackSamplingRequestBuilder with fn as_profiling_request_builder(
  self,
) {
  ProfilingRequestBuilder::from_jobject(self.0)
}

///|
pub extend StackSamplingRequestBuilder with IsProfilingRequestBuilder::{
  as_profiling_request_builder,
}

///|
pub impl @JavaLang.IsObject for StackSamplingRequestBuilder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StackSamplingRequestBuilder with @JavaLang.IsObject::{as_object}

///|
let m_stack_sampling_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/StackSamplingRequestBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/StackSamplingRequestBuilder#StackSamplingRequestBuilder()>
pub fn StackSamplingRequestBuilder::new() -> StackSamplingRequestBuilder {
  let made = m_stack_sampling_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => StackSamplingRequestBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StackSamplingRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_stack_sampling_request_builder__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/StackSamplingRequestBuilder", b"getParams", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/StackSamplingRequestBuilder#getParams()>
pub fn StackSamplingRequestBuilder::params(
  self : StackSamplingRequestBuilder,
) -> @AndroidOs.Bundle {
  let value = m_stack_sampling_request_builder__params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_stack_sampling_request_builder__profiling_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/StackSamplingRequestBuilder", b"getProfilingType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/StackSamplingRequestBuilder#getProfilingType()>
pub fn StackSamplingRequestBuilder::profiling_type(
  self : StackSamplingRequestBuilder,
) -> Int32 {
  let value = m_stack_sampling_request_builder__profiling_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_stack_sampling_request_builder__set_buffer_size_kb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/StackSamplingRequestBuilder", b"setBufferSizeKb", b"(I)Landroidx/core/os/StackSamplingRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/StackSamplingRequestBuilder#setBufferSizeKb(int)>
pub fn StackSamplingRequestBuilder::set_buffer_size_kb(
  self : StackSamplingRequestBuilder,
  buffer_size_kb : Int32,
) -> StackSamplingRequestBuilder {
  let value = m_stack_sampling_request_builder__set_buffer_size_kb.invoke_obj_i32(
    self.0,
    buffer_size_kb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StackSamplingRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StackSamplingRequestBuilder::from_jobject(obj)
  }
}

///|
let m_stack_sampling_request_builder__set_duration_ms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/StackSamplingRequestBuilder", b"setDurationMs", b"(I)Landroidx/core/os/StackSamplingRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/StackSamplingRequestBuilder#setDurationMs(int)>
pub fn StackSamplingRequestBuilder::set_duration_ms(
  self : StackSamplingRequestBuilder,
  duration_ms : Int32,
) -> StackSamplingRequestBuilder {
  let value = m_stack_sampling_request_builder__set_duration_ms.invoke_obj_i32(
    self.0,
    duration_ms,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StackSamplingRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StackSamplingRequestBuilder::from_jobject(obj)
  }
}

///|
let m_stack_sampling_request_builder__set_sampling_frequency_hz : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/StackSamplingRequestBuilder", b"setSamplingFrequencyHz", b"(I)Landroidx/core/os/StackSamplingRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/StackSamplingRequestBuilder#setSamplingFrequencyHz(int)>
pub fn StackSamplingRequestBuilder::set_sampling_frequency_hz(
  self : StackSamplingRequestBuilder,
  sampling_frequency_hz : Int32,
) -> StackSamplingRequestBuilder {
  let value = m_stack_sampling_request_builder__set_sampling_frequency_hz.invoke_obj_i32(
    self.0,
    sampling_frequency_hz,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      StackSamplingRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StackSamplingRequestBuilder::from_jobject(obj)
  }
}

///|
let m_stack_sampling_request_builder__this : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/StackSamplingRequestBuilder", b"getThis", b"()Landroidx/core/os/StackSamplingRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/StackSamplingRequestBuilder#getThis()>
pub fn StackSamplingRequestBuilder::this(
  self : StackSamplingRequestBuilder,
) -> StackSamplingRequestBuilder {
  let value = m_stack_sampling_request_builder__this.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      StackSamplingRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => StackSamplingRequestBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] StackSamplingRequestBuilder::cast(
  obj : T,
) -> StackSamplingRequestBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#setTag(java.lang.String)>
pub fn StackSamplingRequestBuilder::set_tag(
  self : StackSamplingRequestBuilder,
  tag : String,
) -> StackSamplingRequestBuilder {
  let super_ : ProfilingRequestBuilder[StackSamplingRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.set_tag(tag)
}

///|
/// signature: (Landroid/os/CancellationSignal;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#setCancellationSignal(android.os.CancellationSignal)>
pub fn[T : @AndroidOs.IsCancellationSignal] StackSamplingRequestBuilder::set_cancellation_signal(
  self : StackSamplingRequestBuilder,
  cancellation_signal : T,
) -> StackSamplingRequestBuilder {
  let super_ : ProfilingRequestBuilder[StackSamplingRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.set_cancellation_signal(cancellation_signal)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#build()>
pub fn StackSamplingRequestBuilder::build(
  self : StackSamplingRequestBuilder,
) -> ProfilingRequest {
  let super_ : ProfilingRequestBuilder[StackSamplingRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.build()
}
