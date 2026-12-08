///|
/// The default `Logger` implementation that writes to logcat when the requests meet or exceed the `loggingLevel` specified in the constructor.
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger>
/// java: androidx.work.Logger$LogcatLogger
pub struct Logger_LogcatLogger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Logger_LogcatLogger with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Logger_LogcatLogger with fn from_jobject(
  obj,
) {
  Logger_LogcatLogger(obj)
}

///|
pub impl @JniRuntime.JavaObject for Logger_LogcatLogger with fn static_class_name() {
  Some(b"androidx/work/Logger$LogcatLogger")
}

///|
pub impl Eq for Logger_LogcatLogger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Logger_LogcatLogger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Logger_LogcatLogger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Logger_LogcatLogger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Logger_LogcatLogger with Eq::{equal, not_equal}

///|
pub extend Logger_LogcatLogger with Hash::{hash_combine, hash}

///|
pub extend Logger_LogcatLogger with Show::{output, to_string}

///|
pub impl @debug.Debug for Logger_LogcatLogger with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Logger_LogcatLogger",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Logger_LogcatLogger with @debug.Debug::{to_repr}

///|
pub(open) trait IsLogger_LogcatLogger {
  fn as_logger_logcat_logger(Self) -> Logger_LogcatLogger
}

///|
pub impl IsLogger_LogcatLogger for Logger_LogcatLogger with fn as_logger_logcat_logger(
  self,
) {
  self
}

///|
pub extend Logger_LogcatLogger with IsLogger_LogcatLogger::{
  as_logger_logcat_logger,
}

///|
pub impl IsLogger for Logger_LogcatLogger with fn as_logger(self) {
  Logger::from_jobject(self.0)
}

///|
pub extend Logger_LogcatLogger with IsLogger::{as_logger}

///|
pub impl @JavaLang.IsObject for Logger_LogcatLogger with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Logger_LogcatLogger with @JavaLang.IsObject::{as_object}

///|
let m_logger_logcat_logger__debug : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"debug", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#debug(java.lang.String,%20java.lang.String)>
pub fn Logger_LogcatLogger::debug(
  self : Logger_LogcatLogger,
  tag : String,
  message : String,
) -> Unit {
  let args = m_logger_logcat_logger__debug.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, message)
  m_logger_logcat_logger__debug.invoke_void(self.0, args)
  args.drop_locals()
  m_logger_logcat_logger__debug.release_args()
}

///|
let m_logger_logcat_logger__debug_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"debug", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#debug(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Logger_LogcatLogger::debug_throwable(
  self : Logger_LogcatLogger,
  tag : String,
  message : String,
  throwable : T,
) -> Unit {
  let args = m_logger_logcat_logger__debug_throwable.borrow_args(3)
  args.set_string(0, tag)
  args.set_string(1, message)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  m_logger_logcat_logger__debug_throwable.invoke_void(self.0, args)
  args.drop_locals()
  m_logger_logcat_logger__debug_throwable.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_logger_logcat_logger__error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"error", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#error(java.lang.String,%20java.lang.String)>
pub fn Logger_LogcatLogger::error(
  self : Logger_LogcatLogger,
  tag : String,
  message : String,
) -> Unit {
  let args = m_logger_logcat_logger__error.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, message)
  m_logger_logcat_logger__error.invoke_void(self.0, args)
  args.drop_locals()
  m_logger_logcat_logger__error.release_args()
}

///|
let m_logger_logcat_logger__error_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"error", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#error(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Logger_LogcatLogger::error_throwable(
  self : Logger_LogcatLogger,
  tag : String,
  message : String,
  throwable : T,
) -> Unit {
  let args = m_logger_logcat_logger__error_throwable.borrow_args(3)
  args.set_string(0, tag)
  args.set_string(1, message)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  m_logger_logcat_logger__error_throwable.invoke_void(self.0, args)
  args.drop_locals()
  m_logger_logcat_logger__error_throwable.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_logger_logcat_logger__info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"info", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#info(java.lang.String,%20java.lang.String)>
pub fn Logger_LogcatLogger::info(
  self : Logger_LogcatLogger,
  tag : String,
  message : String,
) -> Unit {
  let args = m_logger_logcat_logger__info.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, message)
  m_logger_logcat_logger__info.invoke_void(self.0, args)
  args.drop_locals()
  m_logger_logcat_logger__info.release_args()
}

///|
let m_logger_logcat_logger__info_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"info", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#info(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Logger_LogcatLogger::info_throwable(
  self : Logger_LogcatLogger,
  tag : String,
  message : String,
  throwable : T,
) -> Unit {
  let args = m_logger_logcat_logger__info_throwable.borrow_args(3)
  args.set_string(0, tag)
  args.set_string(1, message)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  m_logger_logcat_logger__info_throwable.invoke_void(self.0, args)
  args.drop_locals()
  m_logger_logcat_logger__info_throwable.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_logger_logcat_logger__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#LogcatLogger(int)>
pub fn Logger_LogcatLogger::new(logging_level : Int32) -> Logger_LogcatLogger {
  let made = m_logger_logcat_logger__new.invoke_new_i32(logging_level)
  match made {
    Some(obj) => Logger_LogcatLogger::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Logger_LogcatLogger::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_logger_logcat_logger__verbose : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"verbose", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#verbose(java.lang.String,%20java.lang.String)>
pub fn Logger_LogcatLogger::verbose(
  self : Logger_LogcatLogger,
  tag : String,
  message : String,
) -> Unit {
  let args = m_logger_logcat_logger__verbose.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, message)
  m_logger_logcat_logger__verbose.invoke_void(self.0, args)
  args.drop_locals()
  m_logger_logcat_logger__verbose.release_args()
}

///|
let m_logger_logcat_logger__verbose_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"verbose", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#verbose(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Logger_LogcatLogger::verbose_throwable(
  self : Logger_LogcatLogger,
  tag : String,
  message : String,
  throwable : T,
) -> Unit {
  let args = m_logger_logcat_logger__verbose_throwable.borrow_args(3)
  args.set_string(0, tag)
  args.set_string(1, message)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  m_logger_logcat_logger__verbose_throwable.invoke_void(self.0, args)
  args.drop_locals()
  m_logger_logcat_logger__verbose_throwable.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_logger_logcat_logger__warning : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"warning", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#warning(java.lang.String,%20java.lang.String)>
pub fn Logger_LogcatLogger::warning(
  self : Logger_LogcatLogger,
  tag : String,
  message : String,
) -> Unit {
  let args = m_logger_logcat_logger__warning.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, message)
  m_logger_logcat_logger__warning.invoke_void(self.0, args)
  args.drop_locals()
  m_logger_logcat_logger__warning.release_args()
}

///|
let m_logger_logcat_logger__warning_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger$LogcatLogger", b"warning", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger.LogcatLogger#warning(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Logger_LogcatLogger::warning_throwable(
  self : Logger_LogcatLogger,
  tag : String,
  message : String,
  throwable : T,
) -> Unit {
  let args = m_logger_logcat_logger__warning_throwable.borrow_args(3)
  args.set_string(0, tag)
  args.set_string(1, message)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  m_logger_logcat_logger__warning_throwable.invoke_void(self.0, args)
  args.drop_locals()
  m_logger_logcat_logger__warning_throwable.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] Logger_LogcatLogger::cast(
  obj : T,
) -> Logger_LogcatLogger? {
  @JniRuntime.cast(obj.as_jobject())
}
