///|
/// A utility class to help log timings splits throughout a method call.
/// Docs: <https://developer.android.com/reference/android/util/TimingLogger>
/// java: android.util.TimingLogger
pub struct TimingLogger(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for TimingLogger with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for TimingLogger with fn from_jobject(obj) {
  TimingLogger(obj)
}

///|
pub impl @JniRuntime.JavaObject for TimingLogger with fn static_class_name() {
  Some(b"android/util/TimingLogger")
}

///|
pub impl Eq for TimingLogger with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for TimingLogger with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for TimingLogger with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend TimingLogger with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend TimingLogger with Eq::{equal, not_equal}

///|
pub extend TimingLogger with Hash::{hash_combine, hash}

///|
pub extend TimingLogger with Show::{output, to_string}

///|
pub impl @debug.Debug for TimingLogger with fn to_repr(self) {
  @debug.Repr::opaque_("TimingLogger", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend TimingLogger with @debug.Debug::{to_repr}

///|
pub(open) trait IsTimingLogger {
  fn as_timing_logger(Self) -> TimingLogger
}

///|
pub impl IsTimingLogger for TimingLogger with fn as_timing_logger(self) {
  self
}

///|
pub extend TimingLogger with IsTimingLogger::{as_timing_logger}

///|
pub impl @JavaLang.IsObject for TimingLogger with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend TimingLogger with @JavaLang.IsObject::{as_object}

///|
let m_timing_logger__add_split : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TimingLogger", b"addSplit", b"(Ljava/lang/String;)V", false,
)

///|
/// Add a split for the current time, labeled with splitLabel.
/// Docs: <https://developer.android.com/reference/android/util/TimingLogger#addSplit(java.lang.String)>
pub fn TimingLogger::add_split(
  self : TimingLogger,
  split_label : String,
) -> Unit {
  let args = m_timing_logger__add_split.borrow_args(1)
  args.set_string(0, split_label)
  m_timing_logger__add_split.invoke_void(self.0, args)
  args.drop_locals()
  m_timing_logger__add_split.release_args()
}

///|
let m_timing_logger__dump_to_log : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TimingLogger", b"dumpToLog", b"()V", false,
)

///|
/// Dumps the timings to the log using Log.d().
/// Docs: <https://developer.android.com/reference/android/util/TimingLogger#dumpToLog()>
pub fn TimingLogger::dump_to_log(self : TimingLogger) -> Unit {
  m_timing_logger__dump_to_log.invoke_void_0(self.0)
}

///|
let m_timing_logger__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TimingLogger", b"<init>", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Create and initialize a TimingLogger object that will log using the specific tag.
/// Docs: <https://developer.android.com/reference/android/util/TimingLogger#TimingLogger(java.lang.String,%20java.lang.String)>
pub fn TimingLogger::new(tag : String, label : String) -> TimingLogger {
  let args = m_timing_logger__new.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, label)
  let made = m_timing_logger__new.invoke_new(args)
  args.drop_locals()
  m_timing_logger__new.release_args()
  match made {
    Some(obj) => TimingLogger::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      TimingLogger::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_timing_logger__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TimingLogger", b"reset", b"()V", false,
)

///|
/// Clear and initialize a TimingLogger object that will log using the tag and label that was specified previously, either via the constructor or a call to reset(tag, label).
/// Docs: <https://developer.android.com/reference/android/util/TimingLogger#reset()>
pub fn TimingLogger::reset(self : TimingLogger) -> Unit {
  m_timing_logger__reset.invoke_void_0(self.0)
}

///|
let m_timing_logger__reset_string_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/TimingLogger", b"reset", b"(Ljava/lang/String;Ljava/lang/String;)V",
  false,
)

///|
/// Clear and initialize a TimingLogger object that will log using the specific tag.
/// Docs: <https://developer.android.com/reference/android/util/TimingLogger#reset(java.lang.String,%20java.lang.String)>
pub fn TimingLogger::reset_string_string(
  self : TimingLogger,
  tag : String,
  label : String,
) -> Unit {
  let args = m_timing_logger__reset_string_string.borrow_args(2)
  args.set_string(0, tag)
  args.set_string(1, label)
  m_timing_logger__reset_string_string.invoke_void(self.0, args)
  args.drop_locals()
  m_timing_logger__reset_string_string.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] TimingLogger::cast(obj : T) -> TimingLogger? {
  @JniRuntime.cast(obj.as_jobject())
}
