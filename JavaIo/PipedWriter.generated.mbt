///|
/// Docs: <https://developer.android.com/reference/java/io/PipedWriter>
/// java: java.io.PipedWriter
pub struct PipedWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PipedWriter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PipedWriter with fn from_jobject(obj) {
  PipedWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for PipedWriter with fn static_class_name() {
  Some(b"java/io/PipedWriter")
}

///|
pub impl Eq for PipedWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PipedWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PipedWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PipedWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PipedWriter with Eq::{equal, not_equal}

///|
pub extend PipedWriter with Hash::{hash_combine, hash}

///|
pub extend PipedWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for PipedWriter with fn to_repr(self) {
  @debug.Repr::opaque_("PipedWriter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PipedWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsPipedWriter {
  fn as_piped_writer(Self) -> PipedWriter
}

///|
pub impl IsPipedWriter for PipedWriter with fn as_piped_writer(self) {
  self
}

///|
pub extend PipedWriter with IsPipedWriter::{as_piped_writer}

///|
pub impl IsCloseable for PipedWriter with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend PipedWriter with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for PipedWriter with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend PipedWriter with IsFlushable::{as_flushable}

///|
pub impl IsWriter for PipedWriter with fn as_writer(self) {
  Writer::from_jobject(self.0)
}

///|
pub extend PipedWriter with IsWriter::{as_writer}

///|
pub impl @JavaLang.IsAppendable for PipedWriter with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend PipedWriter with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsAutoCloseable for PipedWriter with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend PipedWriter with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for PipedWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PipedWriter with @JavaLang.IsObject::{as_object}

///|
let m_piped_writer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedWriter", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedWriter#close()>
pub fn PipedWriter::close(
  self : PipedWriter,
) -> Unit raise @JniRuntime.JniError {
  m_piped_writer__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_piped_writer__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedWriter", b"connect", b"(Ljava/io/PipedReader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedWriter#connect(java.io.PipedReader)>
pub fn[T : IsPipedReader] PipedWriter::connect(
  self : PipedWriter,
  snk : T,
) -> Unit raise @JniRuntime.JniError {
  m_piped_writer__connect.invoke_void_obj(
    self.0,
    snk.as_piped_reader().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_piped_writer__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedWriter", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedWriter#flush()>
pub fn PipedWriter::flush(
  self : PipedWriter,
) -> Unit raise @JniRuntime.JniError {
  m_piped_writer__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_piped_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedWriter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedWriter#PipedWriter()>
pub fn PipedWriter::new() -> PipedWriter {
  let made = m_piped_writer__new.invoke_new_0()
  match made {
    Some(obj) => PipedWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PipedWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_piped_writer__new_piped_reader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedWriter", b"<init>", b"(Ljava/io/PipedReader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedWriter#PipedWriter(java.io.PipedReader)>
pub fn[T : IsPipedReader] PipedWriter::new_piped_reader(
  snk : T,
) -> PipedWriter raise @JniRuntime.JniError {
  let made = m_piped_writer__new_piped_reader.invoke_new_obj(
    snk.as_piped_reader().as_jobject(),
  )
  match made {
    Some(obj) => PipedWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_piped_writer__write_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedWriter", b"write", b"([CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedWriter#write(char[],%20int,%20int)>
pub fn PipedWriter::write_array_char_int_int(
  self : PipedWriter,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_piped_writer__write_array_char_int_int.invoke_void_obj_i32_i32(
    self.0,
    cbuf.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_piped_writer__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedWriter", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedWriter#write(int)>
pub fn PipedWriter::write_int(
  self : PipedWriter,
  c : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_piped_writer__write_int.invoke_void_i32(self.0, c)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] PipedWriter::cast(obj : T) -> PipedWriter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(char[])>
pub fn PipedWriter::write_array_char(
  self : PipedWriter,
  cbuf : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write_array_char(cbuf)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(java.lang.String)>
pub fn PipedWriter::write(
  self : PipedWriter,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write(str)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(java.lang.String,%20int,%20int)>
pub fn PipedWriter::write_int_int(
  self : PipedWriter,
  str : String,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write_int_int(str, off, len)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] PipedWriter::append(
  self : PipedWriter,
  csq : T,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append(csq)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] PipedWriter::append_int_int(
  self : PipedWriter,
  csq : T,
  start : Int32,
  end : Int32,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append_int_int(csq, start, end)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(char)>
pub fn PipedWriter::append_char(
  self : PipedWriter,
  c : UInt16,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append_char(c)
}
