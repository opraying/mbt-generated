///|
/// Implementation of a `android.util.Printer` that sends its output to a `java.io.PrintWriter`.
/// Docs: <https://developer.android.com/reference/android/util/PrintWriterPrinter>
/// java: android.util.PrintWriterPrinter
pub struct PrintWriterPrinter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PrintWriterPrinter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PrintWriterPrinter with fn from_jobject(obj) {
  PrintWriterPrinter(obj)
}

///|
pub impl @JniRuntime.JavaObject for PrintWriterPrinter with fn static_class_name() {
  Some(b"android/util/PrintWriterPrinter")
}

///|
pub impl Eq for PrintWriterPrinter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PrintWriterPrinter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PrintWriterPrinter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PrintWriterPrinter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PrintWriterPrinter with Eq::{equal, not_equal}

///|
pub extend PrintWriterPrinter with Hash::{hash_combine, hash}

///|
pub extend PrintWriterPrinter with Show::{output, to_string}

///|
pub impl @debug.Debug for PrintWriterPrinter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PrintWriterPrinter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PrintWriterPrinter with @debug.Debug::{to_repr}

///|
pub(open) trait IsPrintWriterPrinter {
  fn as_print_writer_printer(Self) -> PrintWriterPrinter
}

///|
pub impl IsPrintWriterPrinter for PrintWriterPrinter with fn as_print_writer_printer(
  self,
) {
  self
}

///|
pub extend PrintWriterPrinter with IsPrintWriterPrinter::{
  as_print_writer_printer,
}

///|
pub impl IsPrinter for PrintWriterPrinter with fn as_printer(self) {
  Printer::from_jobject(self.0)
}

///|
pub extend PrintWriterPrinter with IsPrinter::{as_printer}

///|
pub impl @JavaLang.IsObject for PrintWriterPrinter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PrintWriterPrinter with @JavaLang.IsObject::{as_object}

///|
let m_print_writer_printer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/PrintWriterPrinter", b"<init>", b"(Ljava/io/PrintWriter;)V", false,
)

///|
/// Create a new Printer that sends to a PrintWriter object.
/// Docs: <https://developer.android.com/reference/android/util/PrintWriterPrinter#PrintWriterPrinter(java.io.PrintWriter)>
pub fn[T : @JavaIo.IsPrintWriter] PrintWriterPrinter::new(
  pw : T,
) -> PrintWriterPrinter {
  let made = m_print_writer_printer__new.invoke_new_obj(
    pw.as_print_writer().as_jobject(),
  )
  match made {
    Some(obj) => PrintWriterPrinter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PrintWriterPrinter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_print_writer_printer__println : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/PrintWriterPrinter", b"println", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/PrintWriterPrinter#println(java.lang.String)>
pub fn PrintWriterPrinter::println(
  self : PrintWriterPrinter,
  x : String,
) -> Unit {
  let args = m_print_writer_printer__println.borrow_args(1)
  args.set_string(0, x)
  m_print_writer_printer__println.invoke_void(self.0, args)
  args.drop_locals()
  m_print_writer_printer__println.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] PrintWriterPrinter::cast(
  obj : T,
) -> PrintWriterPrinter? {
  @JniRuntime.cast(obj.as_jobject())
}
