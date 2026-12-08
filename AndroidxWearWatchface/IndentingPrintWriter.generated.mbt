///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/IndentingPrintWriter>
/// java: androidx.wear.watchface.IndentingPrintWriter
pub struct IndentingPrintWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for IndentingPrintWriter with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for IndentingPrintWriter with fn from_jobject(
  obj,
) {
  IndentingPrintWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for IndentingPrintWriter with fn static_class_name() {
  Some(b"androidx/wear/watchface/IndentingPrintWriter")
}

///|
pub impl Eq for IndentingPrintWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for IndentingPrintWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for IndentingPrintWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend IndentingPrintWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend IndentingPrintWriter with Eq::{equal, not_equal}

///|
pub extend IndentingPrintWriter with Hash::{hash_combine, hash}

///|
pub extend IndentingPrintWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for IndentingPrintWriter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "IndentingPrintWriter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend IndentingPrintWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsIndentingPrintWriter {
  fn as_indenting_print_writer(Self) -> IndentingPrintWriter
}

///|
pub impl IsIndentingPrintWriter for IndentingPrintWriter with fn as_indenting_print_writer(
  self,
) {
  self
}

///|
pub extend IndentingPrintWriter with IsIndentingPrintWriter::{
  as_indenting_print_writer,
}

///|
pub impl @AndroidUtil.IsPrinter for IndentingPrintWriter with fn as_printer(
  self,
) {
  @AndroidUtil.Printer::from_jobject(self.0)
}

///|
pub extend IndentingPrintWriter with @AndroidUtil.IsPrinter::{as_printer}

///|
pub impl @JavaLang.IsObject for IndentingPrintWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend IndentingPrintWriter with @JavaLang.IsObject::{as_object}

///|
let m_indenting_print_writer__decrease_indent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/IndentingPrintWriter", b"decreaseIndent", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/IndentingPrintWriter#decreaseIndent()>
pub fn IndentingPrintWriter::decrease_indent(
  self : IndentingPrintWriter,
) -> Unit {
  m_indenting_print_writer__decrease_indent.invoke_void_0(self.0)
}

///|
let m_indenting_print_writer__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/IndentingPrintWriter", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/IndentingPrintWriter#flush()>
pub fn IndentingPrintWriter::flush(self : IndentingPrintWriter) -> Unit {
  m_indenting_print_writer__flush.invoke_void_0(self.0)
}

///|
let m_indenting_print_writer__increase_indent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/IndentingPrintWriter", b"increaseIndent", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/IndentingPrintWriter#increaseIndent()>
pub fn IndentingPrintWriter::increase_indent(
  self : IndentingPrintWriter,
) -> Unit {
  m_indenting_print_writer__increase_indent.invoke_void_0(self.0)
}

///|
let m_indenting_print_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/IndentingPrintWriter", b"<init>", b"(Ljava/io/Writer;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/IndentingPrintWriter#IndentingPrintWriter(java.io.Writer,%20java.lang.String)>
pub fn[T : @JavaIo.IsWriter] IndentingPrintWriter::new(
  writer : T,
  single_indent : String,
) -> IndentingPrintWriter {
  let args = m_indenting_print_writer__new.borrow_args(2)
  let held0 = writer.as_writer().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, single_indent)
  let made = m_indenting_print_writer__new.invoke_new(args)
  args.drop_locals()
  m_indenting_print_writer__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => IndentingPrintWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      IndentingPrintWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_indenting_print_writer__print : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/IndentingPrintWriter", b"print", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/IndentingPrintWriter#print(java.lang.String)>
pub fn IndentingPrintWriter::print(
  self : IndentingPrintWriter,
  string : String?,
) -> Unit {
  let args = m_indenting_print_writer__print.borrow_args(1)
  args.set_string_opt(0, string)
  m_indenting_print_writer__print.invoke_void(self.0, args)
  args.drop_locals()
  m_indenting_print_writer__print.release_args()
}

///|
let m_indenting_print_writer__println : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/IndentingPrintWriter", b"println", b"(Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/IndentingPrintWriter#println(java.lang.String)>
pub fn IndentingPrintWriter::println(
  self : IndentingPrintWriter,
  string : String,
) -> Unit {
  let args = m_indenting_print_writer__println.borrow_args(1)
  args.set_string(0, string)
  m_indenting_print_writer__println.invoke_void(self.0, args)
  args.drop_locals()
  m_indenting_print_writer__println.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] IndentingPrintWriter::cast(
  obj : T,
) -> IndentingPrintWriter? {
  @JniRuntime.cast(obj.as_jobject())
}
