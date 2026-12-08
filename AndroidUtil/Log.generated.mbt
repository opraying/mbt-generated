///|
/// API for sending log output.
/// Docs: <https://developer.android.com/reference/android/util/Log>
/// java: android.util.Log
pub struct Log(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Log with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Log with fn from_jobject(obj) {
  Log(obj)
}

///|
pub impl @JniRuntime.JavaObject for Log with fn static_class_name() {
  Some(b"android/util/Log")
}

///|
pub impl Eq for Log with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Log with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Log with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Log with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Log with Eq::{equal, not_equal}

///|
pub extend Log with Hash::{hash_combine, hash}

///|
pub extend Log with Show::{output, to_string}

///|
pub impl @debug.Debug for Log with fn to_repr(self) {
  @debug.Repr::opaque_("Log", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Log with @debug.Debug::{to_repr}

///|
pub(open) trait IsLog {
  fn as_log(Self) -> Log
}

///|
pub impl IsLog for Log with fn as_log(self) {
  self
}

///|
pub extend Log with IsLog::{as_log}

///|
pub impl @JavaLang.IsObject for Log with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Log with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/util/Log#ASSERT>
pub const Log_ASSERT : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/util/Log#DEBUG>
pub const Log_DEBUG : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/util/Log#ERROR>
pub const Log_ERROR : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/util/Log#INFO>
pub const Log_INFO : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/util/Log#VERBOSE>
pub const Log_VERBOSE : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/util/Log#WARN>
pub const Log_WARN : Int32 = 5

///|
let m_log__d : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"d", b"(Ljava/lang/String;Ljava/lang/String;)I", true,
)

///|
/// Send a `#DEBUG` log message.
/// Docs: <https://developer.android.com/reference/android/util/Log#d(java.lang.String,%20java.lang.String)>
pub fn Log::d(tag : String?, msg : String) -> Int32 {
  let args = m_log__d.borrow_args(2)
  args.set_string_opt(0, tag)
  args.set_string(1, msg)
  let value = m_log__d.invoke_static_i32(args)
  args.drop_locals()
  m_log__d.release_args()
  value
}

///|
let m_log__d_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"d", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I",
  true,
)

///|
/// Send a `#DEBUG` log message and log the exception.
/// Docs: <https://developer.android.com/reference/android/util/Log#d(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Log::d_throwable(
  tag : String?,
  msg : String?,
  tr : T?,
) -> Int32 {
  let args = m_log__d_throwable.borrow_args(3)
  args.set_string_opt(0, tag)
  args.set_string_opt(1, msg)
  let held2 = match tr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_log__d_throwable.invoke_static_i32(args)
  args.drop_locals()
  m_log__d_throwable.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_log__e : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"e", b"(Ljava/lang/String;Ljava/lang/String;)I", true,
)

///|
/// Send an `#ERROR` log message.
/// Docs: <https://developer.android.com/reference/android/util/Log#e(java.lang.String,%20java.lang.String)>
pub fn Log::e(tag : String?, msg : String) -> Int32 {
  let args = m_log__e.borrow_args(2)
  args.set_string_opt(0, tag)
  args.set_string(1, msg)
  let value = m_log__e.invoke_static_i32(args)
  args.drop_locals()
  m_log__e.release_args()
  value
}

///|
let m_log__e_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"e", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I",
  true,
)

///|
/// Send a `#ERROR` log message and log the exception.
/// Docs: <https://developer.android.com/reference/android/util/Log#e(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Log::e_throwable(
  tag : String?,
  msg : String?,
  tr : T?,
) -> Int32 {
  let args = m_log__e_throwable.borrow_args(3)
  args.set_string_opt(0, tag)
  args.set_string_opt(1, msg)
  let held2 = match tr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_log__e_throwable.invoke_static_i32(args)
  args.drop_locals()
  m_log__e_throwable.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_log__get_stack_trace_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"getStackTraceString", b"(Ljava/lang/Throwable;)Ljava/lang/String;",
  true,
)

///|
/// Handy function to get a loggable stack trace from a Throwable
/// Docs: <https://developer.android.com/reference/android/util/Log#getStackTraceString(java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Log::get_stack_trace_string(
  tr : T?,
) -> String {
  let held0 = match tr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  let value = m_log__get_stack_trace_string.invoke_static_string_obj(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_log__i : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"i", b"(Ljava/lang/String;Ljava/lang/String;)I", true,
)

///|
/// Send an `#INFO` log message.
/// Docs: <https://developer.android.com/reference/android/util/Log#i(java.lang.String,%20java.lang.String)>
pub fn Log::i(tag : String?, msg : String) -> Int32 {
  let args = m_log__i.borrow_args(2)
  args.set_string_opt(0, tag)
  args.set_string(1, msg)
  let value = m_log__i.invoke_static_i32(args)
  args.drop_locals()
  m_log__i.release_args()
  value
}

///|
let m_log__i_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"i", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I",
  true,
)

///|
/// Send a `#INFO` log message and log the exception.
/// Docs: <https://developer.android.com/reference/android/util/Log#i(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Log::i_throwable(
  tag : String?,
  msg : String?,
  tr : T?,
) -> Int32 {
  let args = m_log__i_throwable.borrow_args(3)
  args.set_string_opt(0, tag)
  args.set_string_opt(1, msg)
  let held2 = match tr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_log__i_throwable.invoke_static_i32(args)
  args.drop_locals()
  m_log__i_throwable.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_log__is_loggable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"isLoggable", b"(Ljava/lang/String;I)Z", true,
)

///|
/// Checks to see whether or not a log for the specified tag is loggable at the specified level.
/// Docs: <https://developer.android.com/reference/android/util/Log#isLoggable(java.lang.String,%20int)>
pub fn Log::is_loggable(tag : String?, level : Int32) -> Bool {
  let args = m_log__is_loggable.borrow_args(2)
  args.set_string_opt(0, tag)
  args.set_i32(1, level)
  let value = m_log__is_loggable.invoke_static_bool(args)
  args.drop_locals()
  m_log__is_loggable.release_args()
  value
}

///|
let m_log__println : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"println", b"(ILjava/lang/String;Ljava/lang/String;)I", true,
)

///|
/// Low-level logging call.
/// Docs: <https://developer.android.com/reference/android/util/Log#println(int,%20java.lang.String,%20java.lang.String)>
pub fn Log::println(priority : Int32, tag : String?, msg : String) -> Int32 {
  let args = m_log__println.borrow_args(3)
  args.set_i32(0, priority)
  args.set_string_opt(1, tag)
  args.set_string(2, msg)
  let value = m_log__println.invoke_static_i32(args)
  args.drop_locals()
  m_log__println.release_args()
  value
}

///|
let m_log__v : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"v", b"(Ljava/lang/String;Ljava/lang/String;)I", true,
)

///|
/// Send a `#VERBOSE` log message.
/// Docs: <https://developer.android.com/reference/android/util/Log#v(java.lang.String,%20java.lang.String)>
pub fn Log::v(tag : String?, msg : String) -> Int32 {
  let args = m_log__v.borrow_args(2)
  args.set_string_opt(0, tag)
  args.set_string(1, msg)
  let value = m_log__v.invoke_static_i32(args)
  args.drop_locals()
  m_log__v.release_args()
  value
}

///|
let m_log__v_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"v", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I",
  true,
)

///|
/// Send a `#VERBOSE` log message and log the exception.
/// Docs: <https://developer.android.com/reference/android/util/Log#v(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Log::v_throwable(
  tag : String?,
  msg : String?,
  tr : T?,
) -> Int32 {
  let args = m_log__v_throwable.borrow_args(3)
  args.set_string_opt(0, tag)
  args.set_string_opt(1, msg)
  let held2 = match tr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_log__v_throwable.invoke_static_i32(args)
  args.drop_locals()
  m_log__v_throwable.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_log__w : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"w", b"(Ljava/lang/String;Ljava/lang/String;)I", true,
)

///|
/// Send a `#WARN` log message.
/// Docs: <https://developer.android.com/reference/android/util/Log#w(java.lang.String,%20java.lang.String)>
pub fn Log::w(tag : String?, msg : String) -> Int32 {
  let args = m_log__w.borrow_args(2)
  args.set_string_opt(0, tag)
  args.set_string(1, msg)
  let value = m_log__w.invoke_static_i32(args)
  args.drop_locals()
  m_log__w.release_args()
  value
}

///|
let m_log__w_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"w", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I",
  true,
)

///|
/// Send a `#WARN` log message and log the exception.
/// Docs: <https://developer.android.com/reference/android/util/Log#w(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Log::w_throwable(
  tag : String?,
  msg : String?,
  tr : T?,
) -> Int32 {
  let args = m_log__w_throwable.borrow_args(3)
  args.set_string_opt(0, tag)
  args.set_string_opt(1, msg)
  let held2 = match tr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_log__w_throwable.invoke_static_i32(args)
  args.drop_locals()
  m_log__w_throwable.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_log__w_throwable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"w", b"(Ljava/lang/String;Ljava/lang/Throwable;)I", true,
)

///|
/// Send a `#WARN` log message and log the exception.
/// Docs: <https://developer.android.com/reference/android/util/Log#w(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Log::w_throwable_int(
  tag : String?,
  tr : T?,
) -> Int32 {
  let args = m_log__w_throwable_int.borrow_args(2)
  args.set_string_opt(0, tag)
  let held1 = match tr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_log__w_throwable_int.invoke_static_i32(args)
  args.drop_locals()
  m_log__w_throwable_int.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_log__wtf : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"wtf", b"(Ljava/lang/String;Ljava/lang/String;)I", true,
)

///|
/// What a Terrible Failure: Report a condition that should never happen.
/// Docs: <https://developer.android.com/reference/android/util/Log#wtf(java.lang.String,%20java.lang.String)>
pub fn Log::wtf(tag : String?, msg : String?) -> Int32 {
  let args = m_log__wtf.borrow_args(2)
  args.set_string_opt(0, tag)
  args.set_string_opt(1, msg)
  let value = m_log__wtf.invoke_static_i32(args)
  args.drop_locals()
  m_log__wtf.release_args()
  value
}

///|
let m_log__wtf_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"wtf", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I",
  true,
)

///|
/// What a Terrible Failure: Report an exception that should never happen.
/// Docs: <https://developer.android.com/reference/android/util/Log#wtf(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Log::wtf_throwable(
  tag : String?,
  msg : String?,
  tr : T?,
) -> Int32 {
  let args = m_log__wtf_throwable.borrow_args(3)
  args.set_string_opt(0, tag)
  args.set_string_opt(1, msg)
  let held2 = match tr {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_throwable().as_jobject()
  }
  args.set_obj(2, held2)
  let value = m_log__wtf_throwable.invoke_static_i32(args)
  args.drop_locals()
  m_log__wtf_throwable.release_args()
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_log__wtf_throwable_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Log", b"wtf", b"(Ljava/lang/String;Ljava/lang/Throwable;)I", true,
)

///|
/// What a Terrible Failure: Report an exception that should never happen.
/// Docs: <https://developer.android.com/reference/android/util/Log#wtf(java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Log::wtf_throwable_int(
  tag : String?,
  tr : T,
) -> Int32 {
  let args = m_log__wtf_throwable_int.borrow_args(2)
  args.set_string_opt(0, tag)
  let held1 = tr.as_throwable().as_jobject()
  args.set_obj(1, held1)
  let value = m_log__wtf_throwable_int.invoke_static_i32(args)
  args.drop_locals()
  m_log__wtf_throwable_int.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Log::cast(obj : T) -> Log? {
  @JniRuntime.cast(obj.as_jobject())
}
