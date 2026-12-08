///|
/// Docs: <https://developer.android.com/reference/java/io/FilterWriter>
/// java: java.io.FilterWriter
pub struct FilterWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FilterWriter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FilterWriter with fn from_jobject(obj) {
  FilterWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for FilterWriter with fn static_class_name() {
  Some(b"java/io/FilterWriter")
}

///|
pub impl Eq for FilterWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FilterWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FilterWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FilterWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FilterWriter with Eq::{equal, not_equal}

///|
pub extend FilterWriter with Hash::{hash_combine, hash}

///|
pub extend FilterWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for FilterWriter with fn to_repr(self) {
  @debug.Repr::opaque_("FilterWriter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FilterWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsFilterWriter {
  fn as_filter_writer(Self) -> FilterWriter
}

///|
pub impl IsFilterWriter for FilterWriter with fn as_filter_writer(self) {
  self
}

///|
pub extend FilterWriter with IsFilterWriter::{as_filter_writer}

///|
pub impl IsCloseable for FilterWriter with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend FilterWriter with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for FilterWriter with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend FilterWriter with IsFlushable::{as_flushable}

///|
pub impl IsWriter for FilterWriter with fn as_writer(self) {
  Writer::from_jobject(self.0)
}

///|
pub extend FilterWriter with IsWriter::{as_writer}

///|
pub impl @JavaLang.IsAppendable for FilterWriter with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend FilterWriter with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsAutoCloseable for FilterWriter with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend FilterWriter with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for FilterWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FilterWriter with @JavaLang.IsObject::{as_object}

///|
let f_filter_writer__out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/FilterWriter", b"out", b"Ljava/io/Writer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterWriter#out>
pub fn FilterWriter::get_out(self : FilterWriter) -> Writer? {
  match f_filter_writer__out.get_obj(self.0) {
    None => None
    Some(obj) => Some(Writer::from_jobject(obj))
  }
}

///|
pub fn FilterWriter::set_out(self : FilterWriter, value : Writer) -> Unit {
  f_filter_writer__out.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_filter_writer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterWriter", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterWriter#close()>
pub fn FilterWriter::close(
  self : FilterWriter,
) -> Unit raise @JniRuntime.JniError {
  m_filter_writer__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_filter_writer__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterWriter", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterWriter#flush()>
pub fn FilterWriter::flush(
  self : FilterWriter,
) -> Unit raise @JniRuntime.JniError {
  m_filter_writer__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_filter_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterWriter", b"<init>", b"(Ljava/io/Writer;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterWriter#FilterWriter(java.io.Writer)>
pub fn[T : IsWriter] FilterWriter::new(out : T) -> FilterWriter {
  let made = m_filter_writer__new.invoke_new_obj(out.as_writer().as_jobject())
  match made {
    Some(obj) => FilterWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FilterWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_filter_writer__write_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterWriter", b"write", b"([CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterWriter#write(char[],%20int,%20int)>
pub fn FilterWriter::write_array_char_int_int(
  self : FilterWriter,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_filter_writer__write_array_char_int_int.invoke_void_obj_i32_i32(
    self.0,
    cbuf.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_filter_writer__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterWriter", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterWriter#write(int)>
pub fn FilterWriter::write_int(
  self : FilterWriter,
  c : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_filter_writer__write_int.invoke_void_i32(self.0, c)
  @JniRuntime.check_jni()
}

///|
let m_filter_writer__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterWriter", b"write", b"(Ljava/lang/String;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterWriter#write(java.lang.String,%20int,%20int)>
pub fn FilterWriter::write_int_int(
  self : FilterWriter,
  str : String,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_filter_writer__write_int_int.borrow_args(3)
  args.set_string(0, str)
  args.set_i32(1, off)
  args.set_i32(2, len)
  m_filter_writer__write_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_filter_writer__write_int_int.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] FilterWriter::cast(obj : T) -> FilterWriter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(char[])>
pub fn FilterWriter::write_array_char(
  self : FilterWriter,
  cbuf : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write_array_char(cbuf)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(java.lang.String)>
pub fn FilterWriter::write(
  self : FilterWriter,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write(str)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] FilterWriter::append(
  self : FilterWriter,
  csq : T,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append(csq)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] FilterWriter::append_int_int(
  self : FilterWriter,
  csq : T,
  start : Int32,
  end : Int32,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append_int_int(csq, start, end)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(char)>
pub fn FilterWriter::append_char(
  self : FilterWriter,
  c : UInt16,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append_char(c)
}
