///|
/// signature: Landroidx/core/os/ProfilingRequestBuilder<Landroidx/core/os/HeapProfileRequestBuilder;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/HeapProfileRequestBuilder>
/// java: androidx.core.os.HeapProfileRequestBuilder
pub struct HeapProfileRequestBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for HeapProfileRequestBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for HeapProfileRequestBuilder with fn from_jobject(
  obj,
) {
  HeapProfileRequestBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for HeapProfileRequestBuilder with fn static_class_name() {
  Some(b"androidx/core/os/HeapProfileRequestBuilder")
}

///|
pub impl Eq for HeapProfileRequestBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for HeapProfileRequestBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for HeapProfileRequestBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend HeapProfileRequestBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend HeapProfileRequestBuilder with Eq::{equal, not_equal}

///|
pub extend HeapProfileRequestBuilder with Hash::{hash_combine, hash}

///|
pub extend HeapProfileRequestBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for HeapProfileRequestBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "HeapProfileRequestBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend HeapProfileRequestBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsHeapProfileRequestBuilder {
  fn as_heap_profile_request_builder(Self) -> HeapProfileRequestBuilder
}

///|
pub impl IsHeapProfileRequestBuilder for HeapProfileRequestBuilder with fn as_heap_profile_request_builder(
  self,
) {
  self
}

///|
pub extend HeapProfileRequestBuilder with IsHeapProfileRequestBuilder::{
  as_heap_profile_request_builder,
}

///|
pub impl IsProfilingRequestBuilder for HeapProfileRequestBuilder with fn as_profiling_request_builder(
  self,
) {
  ProfilingRequestBuilder::from_jobject(self.0)
}

///|
pub extend HeapProfileRequestBuilder with IsProfilingRequestBuilder::{
  as_profiling_request_builder,
}

///|
pub impl @JavaLang.IsObject for HeapProfileRequestBuilder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend HeapProfileRequestBuilder with @JavaLang.IsObject::{as_object}

///|
let m_heap_profile_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HeapProfileRequestBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/HeapProfileRequestBuilder#HeapProfileRequestBuilder()>
pub fn HeapProfileRequestBuilder::new() -> HeapProfileRequestBuilder {
  let made = m_heap_profile_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => HeapProfileRequestBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      HeapProfileRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_heap_profile_request_builder__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HeapProfileRequestBuilder", b"getParams", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/HeapProfileRequestBuilder#getParams()>
pub fn HeapProfileRequestBuilder::params(
  self : HeapProfileRequestBuilder,
) -> @AndroidOs.Bundle {
  let value = m_heap_profile_request_builder__params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_heap_profile_request_builder__profiling_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HeapProfileRequestBuilder", b"getProfilingType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/HeapProfileRequestBuilder#getProfilingType()>
pub fn HeapProfileRequestBuilder::profiling_type(
  self : HeapProfileRequestBuilder,
) -> Int32 {
  let value = m_heap_profile_request_builder__profiling_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_heap_profile_request_builder__set_buffer_size_kb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HeapProfileRequestBuilder", b"setBufferSizeKb", b"(I)Landroidx/core/os/HeapProfileRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/HeapProfileRequestBuilder#setBufferSizeKb(int)>
pub fn HeapProfileRequestBuilder::set_buffer_size_kb(
  self : HeapProfileRequestBuilder,
  buffer_size_kb : Int32,
) -> HeapProfileRequestBuilder {
  let value = m_heap_profile_request_builder__set_buffer_size_kb.invoke_obj_i32(
    self.0,
    buffer_size_kb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      HeapProfileRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => HeapProfileRequestBuilder::from_jobject(obj)
  }
}

///|
let m_heap_profile_request_builder__set_duration_ms : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HeapProfileRequestBuilder", b"setDurationMs", b"(I)Landroidx/core/os/HeapProfileRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/HeapProfileRequestBuilder#setDurationMs(int)>
pub fn HeapProfileRequestBuilder::set_duration_ms(
  self : HeapProfileRequestBuilder,
  duration_ms : Int32,
) -> HeapProfileRequestBuilder {
  let value = m_heap_profile_request_builder__set_duration_ms.invoke_obj_i32(
    self.0,
    duration_ms,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      HeapProfileRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => HeapProfileRequestBuilder::from_jobject(obj)
  }
}

///|
let m_heap_profile_request_builder__set_sampling_interval_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HeapProfileRequestBuilder", b"setSamplingIntervalBytes", b"(J)Landroidx/core/os/HeapProfileRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/HeapProfileRequestBuilder#setSamplingIntervalBytes(long)>
pub fn HeapProfileRequestBuilder::set_sampling_interval_bytes(
  self : HeapProfileRequestBuilder,
  sampling_interval_bytes : Int64,
) -> HeapProfileRequestBuilder {
  let value = m_heap_profile_request_builder__set_sampling_interval_bytes.invoke_obj_i64(
    self.0,
    sampling_interval_bytes,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      HeapProfileRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => HeapProfileRequestBuilder::from_jobject(obj)
  }
}

///|
let m_heap_profile_request_builder__set_track_java_allocations : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HeapProfileRequestBuilder", b"setTrackJavaAllocations", b"(Z)Landroidx/core/os/HeapProfileRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/HeapProfileRequestBuilder#setTrackJavaAllocations(boolean)>
pub fn HeapProfileRequestBuilder::set_track_java_allocations(
  self : HeapProfileRequestBuilder,
  trace_java_allocations : Bool,
) -> HeapProfileRequestBuilder {
  let args = m_heap_profile_request_builder__set_track_java_allocations.borrow_args(
    1,
  )
  args.set_bool(0, trace_java_allocations)
  let value = m_heap_profile_request_builder__set_track_java_allocations.invoke_obj(
    self.0,
    args,
  )
  m_heap_profile_request_builder__set_track_java_allocations.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      HeapProfileRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => HeapProfileRequestBuilder::from_jobject(obj)
  }
}

///|
let m_heap_profile_request_builder__this : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/HeapProfileRequestBuilder", b"getThis", b"()Landroidx/core/os/HeapProfileRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/HeapProfileRequestBuilder#getThis()>
pub fn HeapProfileRequestBuilder::this(
  self : HeapProfileRequestBuilder,
) -> HeapProfileRequestBuilder {
  let value = m_heap_profile_request_builder__this.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      HeapProfileRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => HeapProfileRequestBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] HeapProfileRequestBuilder::cast(
  obj : T,
) -> HeapProfileRequestBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#setTag(java.lang.String)>
pub fn HeapProfileRequestBuilder::set_tag(
  self : HeapProfileRequestBuilder,
  tag : String,
) -> HeapProfileRequestBuilder {
  let super_ : ProfilingRequestBuilder[HeapProfileRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.set_tag(tag)
}

///|
/// signature: (Landroid/os/CancellationSignal;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#setCancellationSignal(android.os.CancellationSignal)>
pub fn[T : @AndroidOs.IsCancellationSignal] HeapProfileRequestBuilder::set_cancellation_signal(
  self : HeapProfileRequestBuilder,
  cancellation_signal : T,
) -> HeapProfileRequestBuilder {
  let super_ : ProfilingRequestBuilder[HeapProfileRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.set_cancellation_signal(cancellation_signal)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#build()>
pub fn HeapProfileRequestBuilder::build(
  self : HeapProfileRequestBuilder,
) -> ProfilingRequest {
  let super_ : ProfilingRequestBuilder[HeapProfileRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.build()
}
