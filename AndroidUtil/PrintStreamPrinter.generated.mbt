///|
/// Implementation of a `android.util.Printer` that sends its output to a `java.io.PrintStream`.
/// Docs: <https://developer.android.com/reference/android/util/PrintStreamPrinter>
/// java: android.util.PrintStreamPrinter
pub struct PrintStreamPrinter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrintStreamPrinter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrintStreamPrinter with fn from_jobject(obj) {
  PrintStreamPrinter(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrintStreamPrinter with fn static_class_name() {
  Some(b"android/util/PrintStreamPrinter")
}

///|
pub impl Eq for PrintStreamPrinter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrintStreamPrinter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrintStreamPrinter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrintStreamPrinter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrintStreamPrinter with Eq::{equal, not_equal}

///|
pub extend PrintStreamPrinter with Hash::{hash_combine, hash}

///|
pub extend PrintStreamPrinter with Show::{output, to_string}

///|
pub impl @debug.Debug for PrintStreamPrinter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrintStreamPrinter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrintStreamPrinter with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrintStreamPrinter {
  fn as_print_stream_printer(Self) -> PrintStreamPrinter
}

///|
pub impl IsPrintStreamPrinter for PrintStreamPrinter with fn as_print_stream_printer(
  self,
) {
  self
}

///|
pub extend PrintStreamPrinter with IsPrintStreamPrinter::{
  as_print_stream_printer,
}

///|
pub impl IsPrinter for PrintStreamPrinter with fn as_printer(self) {
  Printer::from_jobject(self.0)
}

///|
pub extend PrintStreamPrinter with IsPrinter::{as_printer}

///|
pub impl @JavaLang.IsObject for PrintStreamPrinter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrintStreamPrinter with @JavaLang.IsObject::{as_object}

///|
let m_print_stream_printer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/PrintStreamPrinter", b"<init>", b"(Ljava/io/PrintStream;)V", false,
)

///|
/// Create a new Printer that sends to a PrintWriter object.
/// Docs: <https://developer.android.com/reference/android/util/PrintStreamPrinter#PrintStreamPrinter(java.io.PrintStream)>
pub fn[T : @JavaIo.IsPrintStream] PrintStreamPrinter::new(
  pw : T,
) -> PrintStreamPrinter {
  let made = m_print_stream_printer__new.invoke_new_obj(
    pw.as_print_stream().as_jobject(),
  )
  match made {
    Some(obj) => PrintStreamPrinter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrintStreamPrinter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_print_stream_printer__println : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/PrintStreamPrinter", b"println", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/PrintStreamPrinter#println(java.lang.String)>
pub fn PrintStreamPrinter::println(
  self : PrintStreamPrinter,
  x : String,
) -> Unit {
  let args = m_print_stream_printer__println.borrow_args(1)
  args.set_string(0, x)
  m_print_stream_printer__println.invoke_void(self.0, args)
  args.drop_locals()
  m_print_stream_printer__println.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] PrintStreamPrinter::cast(
  obj : T,
) -> PrintStreamPrinter? {
  @JniRuntime.cast(obj.as_jobject())
}
