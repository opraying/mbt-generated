/// Implementation of a `android.util.Printer` that sends its output to the system log.
/// Docs: <https://developer.android.com/reference/android/util/LogPrinter>
/// java: android.util.LogPrinter
pub struct LogPrinter(@JniRuntime.JObject)

pub impl @JniRuntime.JavaObject for LogPrinter with as_jobject(self) {
  self.0
}

pub impl @JniRuntime.JavaObject for LogPrinter with from_jobject(obj) {
  LogPrinter(obj)
}

pub impl @JniRuntime.JavaObject for LogPrinter with static_class_name() {
  Some(b"android/util/LogPrinter")
}

pub impl Eq for LogPrinter with equal(self, other) {
  self.0 == other.0
}

pub impl Hash for LogPrinter with hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

pub impl Show for LogPrinter with output(self, logger) {
  logger.write_string(self.0.to_string())
}

pub extend LogPrinter with @JniRuntime.JavaObject::{as_jobject, from_jobject, static_class_name, tap}

pub extend LogPrinter with Eq::{equal, not_equal}

pub extend LogPrinter with Hash::{hash_combine, hash}

pub extend LogPrinter with Show::{output, to_string}

pub impl @debug.Debug for LogPrinter with to_repr(self) {
  @debug.Repr::opaque_("LogPrinter", @debug.Repr::literal(self.0.to_string()))
}

pub extend LogPrinter with @debug.Debug::{to_repr}

pub(open) trait IsLogPrinter {
  as_log_printer(Self) -> LogPrinter
}

pub impl IsLogPrinter for LogPrinter with as_log_printer(self) {
  self
}

pub extend LogPrinter with IsLogPrinter::{as_log_printer}

pub impl IsPrinter for LogPrinter with as_printer(self) {
  Printer::from_jobject(self.0)
}

pub extend LogPrinter with IsPrinter::{as_printer}

pub impl @JavaLang.IsObject for LogPrinter with as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

pub extend LogPrinter with @JavaLang.IsObject::{as_object}

let m_log_printer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/LogPrinter", b"<init>", b"(ILjava/lang/String;)V", false)
/// Create a new Printer that sends to the log with the given priority and tag.
/// Docs: <https://developer.android.com/reference/android/util/LogPrinter#LogPrinter(int,%20java.lang.String)>
pub fn LogPrinter::new(priority : Int, tag : String) -> LogPrinter {
  let args = m_log_printer__new.borrow_args(2)
  args.set_i32(0, priority)
  args.set_string(1, tag)
  let made = m_log_printer__new.invoke_new(args)
  args.drop_locals()
  m_log_printer__new.release_args()
  match made {
    Some(obj) => LogPrinter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LogPrinter::from_jobject(@JniRuntime.null_object())
    }
  }
}

let m_log_printer__println : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(b"android/util/LogPrinter", b"println", b"(Ljava/lang/String;)V", false)
/// Docs: <https://developer.android.com/reference/android/util/LogPrinter#println(java.lang.String)>
pub fn LogPrinter::println(self : LogPrinter, x : String) -> Unit {
  let args = m_log_printer__println.borrow_args(1)
  args.set_string(0, x)
  m_log_printer__println.invoke_void(self.0, args)
  args.drop_locals()
  m_log_printer__println.release_args()
}

pub fn[T : @JniRuntime.JavaObject] LogPrinter::cast(obj : T) -> LogPrinter? {
  @JniRuntime.cast(obj.as_jobject())
}

