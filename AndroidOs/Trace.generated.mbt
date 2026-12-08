///|
/// Writes trace events to the system trace buffer.
/// Docs: <https://developer.android.com/reference/android/os/Trace>
/// java: android.os.Trace
pub struct Trace(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Trace with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Trace with fn from_jobject(obj) {
  Trace(obj)
}

///|
pub impl @JniRuntime.JavaObject for Trace with fn static_class_name() {
  Some(b"android/os/Trace")
}

///|
pub impl Eq for Trace with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Trace with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Trace with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Trace with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Trace with Eq::{equal, not_equal}

///|
pub extend Trace with Hash::{hash_combine, hash}

///|
pub extend Trace with Show::{output, to_string}

///|
pub impl @debug.Debug for Trace with fn to_repr(self) {
  @debug.Repr::opaque_("Trace", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Trace with @debug.Debug::{to_repr}

///|
pub(open) trait IsTrace {
  fn as_trace(Self) -> Trace
}

///|
pub impl IsTrace for Trace with fn as_trace(self) {
  self
}

///|
pub extend Trace with IsTrace::{as_trace}

///|
pub impl @JavaLang.IsObject for Trace with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Trace with @JavaLang.IsObject::{as_object}

///|
let m_trace__begin_async_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Trace", b"beginAsyncSection", b"(Ljava/lang/String;I)V", true,
)

///|
/// Writes a trace message to indicate that a given section of code has begun.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Trace#beginAsyncSection(java.lang.String,%20int)>
pub fn Trace::begin_async_section(
  method_name : String,
  cookie : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_trace__begin_async_section.borrow_args(2)
  args.set_string(0, method_name)
  args.set_i32(1, cookie)
  m_trace__begin_async_section.invoke_static_void(args)
  args.drop_locals()
  m_trace__begin_async_section.release_args()
}

///|
pub fn Trace::begin_async_section_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_trace__begin_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Trace", b"beginSection", b"(Ljava/lang/String;)V", true,
)

///|
/// Writes a trace message to indicate that a given section of code has begun.
/// Docs: <https://developer.android.com/reference/android/os/Trace#beginSection(java.lang.String)>
pub fn Trace::begin_section(section_name : String) -> Unit {
  let args = m_trace__begin_section.borrow_args(1)
  args.set_string(0, section_name)
  m_trace__begin_section.invoke_static_void(args)
  args.drop_locals()
  m_trace__begin_section.release_args()
}

///|
let m_trace__end_async_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Trace", b"endAsyncSection", b"(Ljava/lang/String;I)V", true,
)

///|
/// Writes a trace message to indicate that the current method has ended.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Trace#endAsyncSection(java.lang.String,%20int)>
pub fn Trace::end_async_section(
  method_name : String,
  cookie : Int32,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_trace__end_async_section.borrow_args(2)
  args.set_string(0, method_name)
  args.set_i32(1, cookie)
  m_trace__end_async_section.invoke_static_void(args)
  args.drop_locals()
  m_trace__end_async_section.release_args()
}

///|
pub fn Trace::end_async_section_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_trace__end_section : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Trace", b"endSection", b"()V", true,
)

///|
/// Writes a trace message to indicate that a given section of code has ended.
/// Docs: <https://developer.android.com/reference/android/os/Trace#endSection()>
pub fn Trace::end_section() -> Unit {
  m_trace__end_section.invoke_static_void_0()
}

///|
let m_trace__is_enabled : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Trace", b"isEnabled", b"()Z", true,
)

///|
/// Checks whether or not tracing is currently enabled.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Trace#isEnabled()>
pub fn Trace::is_enabled() -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_trace__is_enabled.invoke_static_bool_0()
  value
}

///|
pub fn Trace::is_enabled_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_trace__set_counter : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/Trace", b"setCounter", b"(Ljava/lang/String;J)V", true,
)

///|
/// Writes trace message to indicate the value of a given counter.
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/os/Trace#setCounter(java.lang.String,%20long)>
pub fn Trace::set_counter(
  counter_name : String,
  counter_value : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_trace__set_counter.borrow_args(2)
  args.set_string(0, counter_name)
  args.set_i64(1, counter_value)
  m_trace__set_counter.invoke_static_void(args)
  args.drop_locals()
  m_trace__set_counter.release_args()
}

///|
pub fn Trace::set_counter_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] Trace::cast(obj : T) -> Trace? {
  @JniRuntime.cast(obj.as_jobject())
}
