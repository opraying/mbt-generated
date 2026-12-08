///|
/// Writes trace events to the system trace buffer.
/// Docs: <https://developer.android.com/reference/androidx/core/os/TraceCompat>
/// java: androidx.core.os.TraceCompat
pub struct TraceCompat(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TraceCompat with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TraceCompat with fn from_jobject(obj) {
  TraceCompat(obj)
}

///|
pub impl @JniRuntime.JavaObject for TraceCompat with fn static_class_name() {
  Some(b"androidx/core/os/TraceCompat")
}

///|
pub impl Eq for TraceCompat with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TraceCompat with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TraceCompat with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TraceCompat with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TraceCompat with Eq::{equal, not_equal}

///|
pub extend TraceCompat with Hash::{hash_combine, hash}

///|
pub extend TraceCompat with Show::{output, to_string}

///|
pub impl @debug.Debug for TraceCompat with fn to_repr(self) {
  @debug.Repr::opaque_("TraceCompat", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TraceCompat with @debug.Debug::{to_repr}

///|
pub(open) trait IsTraceCompat {
  fn as_trace_compat(Self) -> TraceCompat
}

///|
pub impl IsTraceCompat for TraceCompat with fn as_trace_compat(self) {
  self
}

///|
pub extend TraceCompat with IsTraceCompat::{as_trace_compat}

///|
pub impl @JavaLang.IsObject for TraceCompat with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TraceCompat with @JavaLang.IsObject::{as_object}

///|
let m_trace_compat__begin_async_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/TraceCompat", b"beginAsyncSection", b"(Ljava/lang/String;I)V",
  true,
)

///|
/// Writes a trace message to indicate that a given section of code has begun.
/// Docs: <https://developer.android.com/reference/androidx/core/os/TraceCompat#beginAsyncSection(java.lang.String,%20int)>
pub fn TraceCompat::begin_async_section(
  method_name : String,
  cookie : Int32,
) -> Unit {
  let args = m_trace_compat__begin_async_section.borrow_args(2)
  args.set_string(0, method_name)
  args.set_i32(1, cookie)
  m_trace_compat__begin_async_section.invoke_static_void(args)
  args.drop_locals()
  m_trace_compat__begin_async_section.release_args()
}

///|
let m_trace_compat__begin_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/TraceCompat", b"beginSection", b"(Ljava/lang/String;)V", true,
)

///|
/// Writes a trace message to indicate that a given section of code has begun.
/// Docs: <https://developer.android.com/reference/androidx/core/os/TraceCompat#beginSection(java.lang.String)>
pub fn TraceCompat::begin_section(section_name : String) -> Unit {
  let args = m_trace_compat__begin_section.borrow_args(1)
  args.set_string(0, section_name)
  m_trace_compat__begin_section.invoke_static_void(args)
  args.drop_locals()
  m_trace_compat__begin_section.release_args()
}

///|
let m_trace_compat__end_async_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/TraceCompat", b"endAsyncSection", b"(Ljava/lang/String;I)V",
  true,
)

///|
/// Writes a trace message to indicate that the current method has ended.
/// Docs: <https://developer.android.com/reference/androidx/core/os/TraceCompat#endAsyncSection(java.lang.String,%20int)>
pub fn TraceCompat::end_async_section(
  method_name : String,
  cookie : Int32,
) -> Unit {
  let args = m_trace_compat__end_async_section.borrow_args(2)
  args.set_string(0, method_name)
  args.set_i32(1, cookie)
  m_trace_compat__end_async_section.invoke_static_void(args)
  args.drop_locals()
  m_trace_compat__end_async_section.release_args()
}

///|
let m_trace_compat__end_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/TraceCompat", b"endSection", b"()V", true,
)

///|
/// Writes a trace message to indicate that a given section of code has ended.
/// Docs: <https://developer.android.com/reference/androidx/core/os/TraceCompat#endSection()>
pub fn TraceCompat::end_section() -> Unit {
  m_trace_compat__end_section.invoke_static_void_0()
}

///|
let m_trace_compat__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/TraceCompat", b"isEnabled", b"()Z", true,
)

///|
/// Checks whether or not tracing is currently enabled.
/// Docs: <https://developer.android.com/reference/androidx/core/os/TraceCompat#isEnabled()>
pub fn TraceCompat::is_enabled() -> Bool {
  let value = m_trace_compat__is_enabled.invoke_static_bool_0()
  value
}

///|
let m_trace_compat__set_counter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/core/os/TraceCompat", b"setCounter", b"(Ljava/lang/String;I)V", true,
)

///|
/// Writes trace message to indicate the value of a given counter.
/// Docs: <https://developer.android.com/reference/androidx/core/os/TraceCompat#setCounter(java.lang.String,%20int)>
pub fn TraceCompat::set_counter(
  counter_name : String,
  counter_value : Int32,
) -> Unit {
  let args = m_trace_compat__set_counter.borrow_args(2)
  args.set_string(0, counter_name)
  args.set_i32(1, counter_value)
  m_trace_compat__set_counter.invoke_static_void(args)
  args.drop_locals()
  m_trace_compat__set_counter.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] TraceCompat::cast(obj : T) -> TraceCompat? {
  @JniRuntime.cast(obj.as_jobject())
}
