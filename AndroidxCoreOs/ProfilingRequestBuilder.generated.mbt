///|
/// signature: <T:Landroidx/core/os/ProfilingRequestBuilder<TT;>;>Ljava/lang/Object;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder>
/// java: androidx.core.os.ProfilingRequestBuilder
pub struct ProfilingRequestBuilder[T](@JniRuntime.JObject)

///|
pub impl[T] @JniRuntime.JavaObject for ProfilingRequestBuilder[T] with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl[T] @JniRuntime.JavaObject for ProfilingRequestBuilder[T] with fn from_jobject(
  obj,
) {
  ProfilingRequestBuilder(obj)
}

///|
pub impl[T] @JniRuntime.JavaObject for ProfilingRequestBuilder[T] with fn static_class_name() {
  Some(b"androidx/core/os/ProfilingRequestBuilder")
}

///|
pub impl[T] Eq for ProfilingRequestBuilder[T] with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl[T] Hash for ProfilingRequestBuilder[T] with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl[T] Show for ProfilingRequestBuilder[T] with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ProfilingRequestBuilder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ProfilingRequestBuilder with Eq::{equal, not_equal}

///|
pub extend ProfilingRequestBuilder with Hash::{hash_combine, hash}

///|
pub extend ProfilingRequestBuilder with Show::{output, to_string}

///|
pub impl[T] @debug.Debug for ProfilingRequestBuilder[T] with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ProfilingRequestBuilder",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ProfilingRequestBuilder with @debug.Debug::{to_repr}

///|
pub(open) trait IsProfilingRequestBuilder {
  fn as_profiling_request_builder(Self) -> ProfilingRequestBuilder[
    @JniRuntime.JObject,
  ]
}

///|
pub impl[T] IsProfilingRequestBuilder for ProfilingRequestBuilder[T] with fn as_profiling_request_builder(
  self,
) {
  ProfilingRequestBuilder::from_jobject(self.0)
}

///|
pub extend ProfilingRequestBuilder with IsProfilingRequestBuilder::{
  as_profiling_request_builder,
}

///|
pub impl[T] @JavaLang.IsObject for ProfilingRequestBuilder[T] with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ProfilingRequestBuilder with @JavaLang.IsObject::{as_object}

///|
let m_profiling_request_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequestBuilder", b"build", b"()Landroidx/core/os/ProfilingRequest;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#build()>
pub fn[T] ProfilingRequestBuilder::build(
  self : ProfilingRequestBuilder[T],
) -> ProfilingRequest {
  let value = m_profiling_request_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ProfilingRequest::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ProfilingRequest::from_jobject(obj)
  }
}

///|
let m_profiling_request_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequestBuilder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#ProfilingRequestBuilder()>
pub fn[T] ProfilingRequestBuilder::new() -> ProfilingRequestBuilder[T] {
  let made = m_profiling_request_builder__new.invoke_new_0()
  match made {
    Some(obj) => ProfilingRequestBuilder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ProfilingRequestBuilder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_profiling_request_builder__params : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequestBuilder", b"getParams", b"()Landroid/os/Bundle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#getParams()>
pub fn[T] ProfilingRequestBuilder::params(
  self : ProfilingRequestBuilder[T],
) -> @AndroidOs.Bundle {
  let value = m_profiling_request_builder__params.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidOs.Bundle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidOs.Bundle::from_jobject(obj)
  }
}

///|
let m_profiling_request_builder__profiling_type : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequestBuilder", b"getProfilingType", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#getProfilingType()>
pub fn[T] ProfilingRequestBuilder::profiling_type(
  self : ProfilingRequestBuilder[T],
) -> Int32 {
  let value = m_profiling_request_builder__profiling_type.invoke_i32_0(self.0)
  value
}

///|
let m_profiling_request_builder__set_cancellation_signal : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequestBuilder", b"setCancellationSignal", b"(Landroid/os/CancellationSignal;)Landroidx/core/os/ProfilingRequestBuilder;",
  false,
)

///|
/// signature: (Landroid/os/CancellationSignal;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#setCancellationSignal(android.os.CancellationSignal)>
pub fn[T : @JniRuntime.JavaObject, W : @AndroidOs.IsCancellationSignal] ProfilingRequestBuilder::set_cancellation_signal(
  self : ProfilingRequestBuilder[T],
  cancellation_signal : W,
) -> T {
  let value = m_profiling_request_builder__set_cancellation_signal.invoke_obj_obj(
    self.0,
    cancellation_signal.as_cancellation_signal().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_profiling_request_builder__set_tag : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequestBuilder", b"setTag", b"(Ljava/lang/String;)Landroidx/core/os/ProfilingRequestBuilder;",
  false,
)

///|
/// signature: (Ljava/lang/String;)TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#setTag(java.lang.String)>
pub fn[T : @JniRuntime.JavaObject] ProfilingRequestBuilder::set_tag(
  self : ProfilingRequestBuilder[T],
  tag : String,
) -> T {
  let args = m_profiling_request_builder__set_tag.borrow_args(1)
  args.set_string(0, tag)
  let value = m_profiling_request_builder__set_tag.invoke_obj(self.0, args)
  args.drop_locals()
  m_profiling_request_builder__set_tag.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
let m_profiling_request_builder__this : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/ProfilingRequestBuilder", b"getThis", b"()Landroidx/core/os/ProfilingRequestBuilder;",
  false,
)

///|
/// signature: ()TT;
/// Docs: <https://developer.android.com/reference/androidx/core/os/ProfilingRequestBuilder#getThis()>
pub fn[T : @JniRuntime.JavaObject] ProfilingRequestBuilder::this(
  self : ProfilingRequestBuilder[T],
) -> T {
  let value = m_profiling_request_builder__this.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      T::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => T::from_jobject(obj)
  }
}

///|
pub fn[W : @JniRuntime.JavaObject, T] ProfilingRequestBuilder::cast(
  obj : W,
) -> ProfilingRequestBuilder[T]? {
  @JniRuntime.cast(obj.as_jobject())
}
