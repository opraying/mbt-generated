///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedWriter>
/// java: java.io.BufferedWriter
pub struct BufferedWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BufferedWriter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BufferedWriter with fn from_jobject(obj) {
  BufferedWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for BufferedWriter with fn static_class_name() {
  Some(b"java/io/BufferedWriter")
}

///|
pub impl Eq for BufferedWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BufferedWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BufferedWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BufferedWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BufferedWriter with Eq::{equal, not_equal}

///|
pub extend BufferedWriter with Hash::{hash_combine, hash}

///|
pub extend BufferedWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for BufferedWriter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BufferedWriter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BufferedWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsBufferedWriter {
  fn as_buffered_writer(Self) -> BufferedWriter
}

///|
pub impl IsBufferedWriter for BufferedWriter with fn as_buffered_writer(self) {
  self
}

///|
pub extend BufferedWriter with IsBufferedWriter::{as_buffered_writer}

///|
pub impl IsCloseable for BufferedWriter with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend BufferedWriter with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for BufferedWriter with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend BufferedWriter with IsFlushable::{as_flushable}

///|
pub impl IsWriter for BufferedWriter with fn as_writer(self) {
  Writer::from_jobject(self.0)
}

///|
pub extend BufferedWriter with IsWriter::{as_writer}

///|
pub impl @JavaLang.IsAppendable for BufferedWriter with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend BufferedWriter with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsAutoCloseable for BufferedWriter with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend BufferedWriter with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for BufferedWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BufferedWriter with @JavaLang.IsObject::{as_object}

///|
let m_buffered_writer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedWriter", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedWriter#close()>
pub fn BufferedWriter::close(
  self : BufferedWriter,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_writer__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_buffered_writer__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedWriter", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedWriter#flush()>
pub fn BufferedWriter::flush(
  self : BufferedWriter,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_writer__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_buffered_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedWriter", b"<init>", b"(Ljava/io/Writer;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedWriter#BufferedWriter(java.io.Writer)>
pub fn[T : IsWriter] BufferedWriter::new(out : T) -> BufferedWriter {
  let made = m_buffered_writer__new.invoke_new_obj(out.as_writer().as_jobject())
  match made {
    Some(obj) => BufferedWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BufferedWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_buffered_writer__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedWriter", b"<init>", b"(Ljava/io/Writer;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedWriter#BufferedWriter(java.io.Writer,%20int)>
pub fn[T : IsWriter] BufferedWriter::new_int(
  out : T,
  sz : Int32,
) -> BufferedWriter {
  let args = m_buffered_writer__new_int.borrow_args(2)
  let held0 = out.as_writer().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, sz)
  let made = m_buffered_writer__new_int.invoke_new(args)
  m_buffered_writer__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => BufferedWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BufferedWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_buffered_writer__new_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedWriter", b"newLine", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedWriter#newLine()>
pub fn BufferedWriter::new_line(
  self : BufferedWriter,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_writer__new_line.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_buffered_writer__write_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedWriter", b"write", b"([CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedWriter#write(char[],%20int,%20int)>
pub fn BufferedWriter::write_array_char_int_int(
  self : BufferedWriter,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_writer__write_array_char_int_int.invoke_void_obj_i32_i32(
    self.0,
    cbuf.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_buffered_writer__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedWriter", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedWriter#write(int)>
pub fn BufferedWriter::write_int(
  self : BufferedWriter,
  c : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_writer__write_int.invoke_void_i32(self.0, c)
  @JniRuntime.check_jni()
}

///|
let m_buffered_writer__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedWriter", b"write", b"(Ljava/lang/String;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedWriter#write(java.lang.String,%20int,%20int)>
pub fn BufferedWriter::write_int_int(
  self : BufferedWriter,
  s : String,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_buffered_writer__write_int_int.borrow_args(3)
  args.set_string(0, s)
  args.set_i32(1, off)
  args.set_i32(2, len)
  m_buffered_writer__write_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_buffered_writer__write_int_int.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] BufferedWriter::cast(
  obj : T,
) -> BufferedWriter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(char[])>
pub fn BufferedWriter::write_array_char(
  self : BufferedWriter,
  cbuf : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write_array_char(cbuf)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(java.lang.String)>
pub fn BufferedWriter::write(
  self : BufferedWriter,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write(str)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] BufferedWriter::append(
  self : BufferedWriter,
  csq : T,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append(csq)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] BufferedWriter::append_int_int(
  self : BufferedWriter,
  csq : T,
  start : Int32,
  end : Int32,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append_int_int(csq, start, end)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(char)>
pub fn BufferedWriter::append_char(
  self : BufferedWriter,
  c : UInt16,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append_char(c)
}
