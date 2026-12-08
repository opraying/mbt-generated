///|
/// signature: Landroidx/core/os/ProfilingRequestBuilder<Landroidx/core/os/JavaHeapDumpRequestBuilder;>;
/// Docs: <https://developer.android.com/reference/androidx/core/os/JavaHeapDumpRequestBuilder>
/// java: androidx.core.os.JavaHeapDumpRequestBuilder
pub struct JavaHeapDumpRequestBuilder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for JavaHeapDumpRequestBuilder with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for JavaHeapDumpRequestBuilder with fn from_jobject(
  obj,
) {
  JavaHeapDumpRequestBuilder(obj)
}

///|
pub impl @JniRuntime.JavaObject for JavaHeapDumpRequestBuilder with fn static_class_name() {
  Some(b"androidx/core/os/JavaHeapDumpRequestBuilder")
}

///|
pub impl Eq for JavaHeapDumpRequestBuilder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for JavaHeapDumpRequestBuilder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for JavaHeapDumpRequestBuilder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend JavaHeapDumpRequestBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend JavaHeapDumpRequestBuilder with Eq::{equal, not_equal}

///|
pub extend JavaHeapDumpRequestBuilder with Hash::{hash_combine, hash}

///|
pub extend JavaHeapDumpRequestBuilder with Show::{output, to_string}

///|
pub impl @debug.Debug for JavaHeapDumpRequestBuilder with fn to_repr(self) {
  @debug.Repr::opaque_(
    "JavaHeapDumpRequestBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend JavaHeapDumpRequestBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsJavaHeapDumpRequestBuilder {
  fn as_java_heap_dump_request_builder(Self) -> JavaHeapDumpRequestBuilder
}

///|
pub impl IsJavaHeapDumpRequestBuilder for JavaHeapDumpRequestBuilder with fn as_java_heap_dump_request_builder(
  self,
) {
  self
}

///|
pub extend JavaHeapDumpRequestBuilder with IsJavaHeapDumpRequestBuilder::{
  as_java_heap_dump_request_builder,
}

///|
pub impl IsProfilingRequestBuilder for JavaHeapDumpRequestBuilder with fn as_profiling_request_builder(
  self,
) {
  ProfilingRequestBuilder::from_jobject(self.0)
}

///|
pub extend JavaHeapDumpRequestBuilder with IsProfilingRequestBuilder::{
  as_profiling_request_builder,
}

///|
pub impl @JavaLang.IsObject for JavaHeapDumpRequestBuilder with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend JavaHeapDumpRequestBuilder with @JavaLang.IsObject::{as_object}

///|
let m_java_heap_dump_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/JavaHeapDumpRequestBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/JavaHeapDumpRequestBuilder#JavaHeapDumpRequestBuilder()>
pub fn JavaHeapDumpRequestBuilder::new() -> JavaHeapDumpRequestBuilder {
  let made = m_java_heap_dump_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => JavaHeapDumpRequestBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      JavaHeapDumpRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_java_heap_dump_request_builder__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/JavaHeapDumpRequestBuilder", b"getParams", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/JavaHeapDumpRequestBuilder#getParams()>
pub fn JavaHeapDumpRequestBuilder::params(
  self : JavaHeapDumpRequestBuilder,
) -> @AndroidOs.Bundle {
  let value = m_java_heap_dump_request_builder__params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_java_heap_dump_request_builder__profiling_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/JavaHeapDumpRequestBuilder", b"getProfilingType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/JavaHeapDumpRequestBuilder#getProfilingType()>
pub fn JavaHeapDumpRequestBuilder::profiling_type(
  self : JavaHeapDumpRequestBuilder,
) -> Int32 {
  let value = m_java_heap_dump_request_builder__profiling_type.invoke_i32_0(
    self.0,
  )
  value
}

///|
let m_java_heap_dump_request_builder__set_buffer_size_kb : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/JavaHeapDumpRequestBuilder", b"setBufferSizeKb", b"(I)Landroidx/core/os/JavaHeapDumpRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/JavaHeapDumpRequestBuilder#setBufferSizeKb(int)>
pub fn JavaHeapDumpRequestBuilder::set_buffer_size_kb(
  self : JavaHeapDumpRequestBuilder,
  buffer_size_kb : Int32,
) -> JavaHeapDumpRequestBuilder {
  let value = m_java_heap_dump_request_builder__set_buffer_size_kb.invoke_obj_i32(
    self.0,
    buffer_size_kb,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      JavaHeapDumpRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JavaHeapDumpRequestBuilder::from_jobject(obj)
  }
}

///|
let m_java_heap_dump_request_builder__this : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/JavaHeapDumpRequestBuilder", b"getThis", b"()Landroidx/core/os/JavaHeapDumpRequestBuilder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/JavaHeapDumpRequestBuilder#getThis()>
pub fn JavaHeapDumpRequestBuilder::this(
  self : JavaHeapDumpRequestBuilder,
) -> JavaHeapDumpRequestBuilder {
  let value = m_java_heap_dump_request_builder__this.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      JavaHeapDumpRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => JavaHeapDumpRequestBuilder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] JavaHeapDumpRequestBuilder::cast(
  obj : T,
) -> JavaHeapDumpRequestBuilder? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// signature: (Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#setTag(java.lang.String)>
pub fn JavaHeapDumpRequestBuilder::set_tag(
  self : JavaHeapDumpRequestBuilder,
  tag : String,
) -> JavaHeapDumpRequestBuilder {
  let super_ : ProfilingRequestBuilder[JavaHeapDumpRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.set_tag(tag)
}

///|
/// signature: (Landroid/os/CancellationSignal;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#setCancellationSignal(android.os.CancellationSignal)>
pub fn[T : @AndroidOs.IsCancellationSignal] JavaHeapDumpRequestBuilder::set_cancellation_signal(
  self : JavaHeapDumpRequestBuilder,
  cancellation_signal : T,
) -> JavaHeapDumpRequestBuilder {
  let super_ : ProfilingRequestBuilder[JavaHeapDumpRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.set_cancellation_signal(cancellation_signal)
}

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#build()>
pub fn JavaHeapDumpRequestBuilder::build(
  self : JavaHeapDumpRequestBuilder,
) -> ProfilingRequest {
  let super_ : ProfilingRequestBuilder[JavaHeapDumpRequestBuilder] = ProfilingRequestBuilder::from_jobject(
    self.0,
  )
  super_.build()
}
