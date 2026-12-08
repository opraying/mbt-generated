///|
/// The class that handles logging requests for `WorkManager`.
/// Docs: <https://developer.android.com/reference/androidx/work/Logger>
/// java: androidx.work.Logger
pub struct Logger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Logger with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Logger with fn from_jobject(obj) {
  Logger(obj)
}

///|
pub impl @JniRuntime.JavaObject for Logger with fn static_class_name() {
  Some(b"androidx/work/Logger")
}

///|
pub impl Eq for Logger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Logger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Logger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Logger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Logger with Eq::{equal, not_equal}

///|
pub extend Logger with Hash::{hash_combine, hash}

///|
pub extend Logger with Show::{output, to_string}

///|
pub impl @debug.Debug for Logger with fn to_repr(self) {
  @debug.Repr::opaque_("Logger", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Logger with @debug.Debug::{to_repr}

///|
pub(open) trait IsLogger {
  fn as_logger(Self) -> Logger
}

///|
pub impl IsLogger for Logger with fn as_logger(self) {
  self
}

///|
pub extend Logger with IsLogger::{as_logger}

///|
pub impl @JavaLang.IsObject for Logger with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Logger with @JavaLang.IsObject::{as_object}

///|
let m_logger__debug : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"debug", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Equivalent to Log.d.
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#debug(java.lang.String,%20java.lang.String)>
pub fn Logger::debug(self : Logger, tag : String, message : String) -> Unit {
  let args = m_logger__debug.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, message)
  m_logger__debug.invoke_void(self.0, args)
  args.drop_locals()
  m_logger__debug.release_args()
}

///|
let m_logger__debug_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"debug", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#debug(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Logger::debug_throwable(
  self : Logger,
  tag : String,
  message : String,
  throwable : T,
) -> Unit {
  let args = m_logger__debug_throwable.borrow_args(3)
  args.set_string(0, tag)
  args.set_string(1, message)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  m_logger__debug_throwable.invoke_void(self.0, args)
  args.drop_locals()
  m_logger__debug_throwable.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_logger__error : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"error", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Equivalent to Log.e.
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#error(java.lang.String,%20java.lang.String)>
pub fn Logger::error(self : Logger, tag : String, message : String) -> Unit {
  let args = m_logger__error.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, message)
  m_logger__error.invoke_void(self.0, args)
  args.drop_locals()
  m_logger__error.release_args()
}

///|
let m_logger__error_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"error", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#error(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Logger::error_throwable(
  self : Logger,
  tag : String,
  message : String,
  throwable : T,
) -> Unit {
  let args = m_logger__error_throwable.borrow_args(3)
  args.set_string(0, tag)
  args.set_string(1, message)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  m_logger__error_throwable.invoke_void(self.0, args)
  args.drop_locals()
  m_logger__error_throwable.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_logger__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"get", b"()Landroidx/work/Logger;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#get()>
pub fn Logger::get() -> Logger {
  let value = m_logger__get.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      Logger::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Logger::from_jobject(obj)
  }
}

///|
let m_logger__info : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"info", b"(Ljava/lang/String;Ljava/lang/String;)V", false,
)

///|
/// Equivalent to Log.i.
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#info(java.lang.String,%20java.lang.String)>
pub fn Logger::info(self : Logger, tag : String, message : String) -> Unit {
  let args = m_logger__info.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, message)
  m_logger__info.invoke_void(self.0, args)
  args.drop_locals()
  m_logger__info.release_args()
}

///|
let m_logger__info_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"info", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#info(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Logger::info_throwable(
  self : Logger,
  tag : String,
  message : String,
  throwable : T,
) -> Unit {
  let args = m_logger__info_throwable.borrow_args(3)
  args.set_string(0, tag)
  args.set_string(1, message)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  m_logger__info_throwable.invoke_void(self.0, args)
  args.drop_locals()
  m_logger__info_throwable.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_logger__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#Logger(int)>
pub fn Logger::new(logging_level : Int32) -> Logger {
  let made = m_logger__new.invoke_new_i32(logging_level)
  match made {
    Some(obj) => Logger::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Logger::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_logger__set_logger : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"setLogger", b"(Landroidx/work/Logger;)V", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#setLogger(androidx.work.Logger)>
pub fn[T : IsLogger] Logger::set_logger(logger : T) -> Unit {
  m_logger__set_logger.invoke_static_void_obj(logger.as_logger().as_jobject())
}

///|
let m_logger__tag_with_prefix : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"tagWithPrefix", b"(Ljava/lang/String;)Ljava/lang/String;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#tagWithPrefix(java.lang.String)>
pub fn Logger::tag_with_prefix(tag : String) -> String {
  let args = m_logger__tag_with_prefix.borrow_args(1)
  args.set_string(0, tag)
  let value = m_logger__tag_with_prefix.invoke_static_string(args)
  args.drop_locals()
  m_logger__tag_with_prefix.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_logger__verbose : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"verbose", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Equivalent to Log.v.
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#verbose(java.lang.String,%20java.lang.String)>
pub fn Logger::verbose(self : Logger, tag : String, message : String) -> Unit {
  let args = m_logger__verbose.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, message)
  m_logger__verbose.invoke_void(self.0, args)
  args.drop_locals()
  m_logger__verbose.release_args()
}

///|
let m_logger__verbose_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"verbose", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#verbose(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Logger::verbose_throwable(
  self : Logger,
  tag : String,
  message : String,
  throwable : T,
) -> Unit {
  let args = m_logger__verbose_throwable.borrow_args(3)
  args.set_string(0, tag)
  args.set_string(1, message)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  m_logger__verbose_throwable.invoke_void(self.0, args)
  args.drop_locals()
  m_logger__verbose_throwable.release_args()
  @JniRuntime.keepalive(held2)
}

///|
let m_logger__warning : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"warning", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Equivalent to Log.w.
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#warning(java.lang.String,%20java.lang.String)>
pub fn Logger::warning(self : Logger, tag : String, message : String) -> Unit {
  let args = m_logger__warning.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, message)
  m_logger__warning.invoke_void(self.0, args)
  args.drop_locals()
  m_logger__warning.release_args()
}

///|
let m_logger__warning_throwable : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Logger", b"warning", b"(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Logger#warning(java.lang.String,%20java.lang.String,%20java.lang.Throwable)>
pub fn[T : @JavaLang.IsThrowable] Logger::warning_throwable(
  self : Logger,
  tag : String,
  message : String,
  throwable : T,
) -> Unit {
  let args = m_logger__warning_throwable.borrow_args(3)
  args.set_string(0, tag)
  args.set_string(1, message)
  let held2 = throwable.as_throwable().as_jobject()
  args.set_obj(2, held2)
  m_logger__warning_throwable.invoke_void(self.0, args)
  args.drop_locals()
  m_logger__warning_throwable.release_args()
  @JniRuntime.keepalive(held2)
}

///|
pub fn[T : @JniRuntime.JavaObject] Logger::cast(obj : T) -> Logger? {
  @JniRuntime.cast(obj.as_jobject())
}
