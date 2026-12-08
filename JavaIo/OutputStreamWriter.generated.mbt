///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter>
/// java: java.io.OutputStreamWriter
pub struct OutputStreamWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OutputStreamWriter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OutputStreamWriter with fn from_jobject(obj) {
  OutputStreamWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for OutputStreamWriter with fn static_class_name() {
  Some(b"java/io/OutputStreamWriter")
}

///|
pub impl Eq for OutputStreamWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OutputStreamWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OutputStreamWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OutputStreamWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OutputStreamWriter with Eq::{equal, not_equal}

///|
pub extend OutputStreamWriter with Hash::{hash_combine, hash}

///|
pub extend OutputStreamWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for OutputStreamWriter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "OutputStreamWriter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend OutputStreamWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsOutputStreamWriter {
  fn as_output_stream_writer(Self) -> OutputStreamWriter
}

///|
pub impl IsOutputStreamWriter for OutputStreamWriter with fn as_output_stream_writer(
  self,
) {
  self
}

///|
pub extend OutputStreamWriter with IsOutputStreamWriter::{
  as_output_stream_writer,
}

///|
pub impl IsCloseable for OutputStreamWriter with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend OutputStreamWriter with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for OutputStreamWriter with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend OutputStreamWriter with IsFlushable::{as_flushable}

///|
pub impl IsWriter for OutputStreamWriter with fn as_writer(self) {
  Writer::from_jobject(self.0)
}

///|
pub extend OutputStreamWriter with IsWriter::{as_writer}

///|
pub impl @JavaLang.IsAppendable for OutputStreamWriter with fn as_appendable(
  self,
) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend OutputStreamWriter with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsAutoCloseable for OutputStreamWriter with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend OutputStreamWriter with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for OutputStreamWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OutputStreamWriter with @JavaLang.IsObject::{as_object}

///|
let m_output_stream_writer__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"append", b"(Ljava/lang/CharSequence;)Ljava/io/Writer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] OutputStreamWriter::append(
  self : OutputStreamWriter,
  csq : T,
) -> Writer? raise @JniRuntime.JniError {
  let value = m_output_stream_writer__append.invoke_obj_obj(
    self.0,
    csq.to_char_sequence(),
  )
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Writer::from_jobject(obj))
  }
}

///|
let m_output_stream_writer__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"append", b"(Ljava/lang/CharSequence;II)Ljava/io/Writer;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] OutputStreamWriter::append_int_int(
  self : OutputStreamWriter,
  csq : T,
  start : Int32,
  end : Int32,
) -> Writer? raise @JniRuntime.JniError {
  let args = m_output_stream_writer__append_int_int.borrow_args(3)
  let held0 = csq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_output_stream_writer__append_int_int.invoke_obj(self.0, args)
  m_output_stream_writer__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(Writer::from_jobject(obj))
  }
}

///|
let m_output_stream_writer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#close()>
pub fn OutputStreamWriter::close(
  self : OutputStreamWriter,
) -> Unit raise @JniRuntime.JniError {
  m_output_stream_writer__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_output_stream_writer__encoding : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"getEncoding", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#getEncoding()>
pub fn OutputStreamWriter::encoding(self : OutputStreamWriter) -> String? {
  let value = m_output_stream_writer__encoding.invoke_string_0(self.0)
  value
}

///|
let m_output_stream_writer__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#flush()>
pub fn OutputStreamWriter::flush(
  self : OutputStreamWriter,
) -> Unit raise @JniRuntime.JniError {
  m_output_stream_writer__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_output_stream_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"<init>", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#OutputStreamWriter(java.io.OutputStream)>
pub fn[T : IsOutputStream] OutputStreamWriter::new(
  out : T,
) -> OutputStreamWriter {
  let made = m_output_stream_writer__new.invoke_new_obj(
    out.as_output_stream().as_jobject(),
  )
  match made {
    Some(obj) => OutputStreamWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputStreamWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_output_stream_writer__new_charset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"<init>", b"(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#OutputStreamWriter(java.io.OutputStream,%20java.nio.charset.Charset)>
pub fn[T0 : IsOutputStream, T1 : @JavaNioCharset.IsCharset] OutputStreamWriter::new_charset(
  out : T0,
  cs : T1,
) -> OutputStreamWriter {
  let args = m_output_stream_writer__new_charset.borrow_args(2)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = cs.as_charset().as_jobject()
  args.set_obj(1, held1)
  let made = m_output_stream_writer__new_charset.invoke_new(args)
  m_output_stream_writer__new_charset.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OutputStreamWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputStreamWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_output_stream_writer__new_charset_encoder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"<init>", b"(Ljava/io/OutputStream;Ljava/nio/charset/CharsetEncoder;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#OutputStreamWriter(java.io.OutputStream,%20java.nio.charset.CharsetEncoder)>
pub fn[T0 : IsOutputStream, T1 : @JavaNioCharset.IsCharsetEncoder] OutputStreamWriter::new_charset_encoder(
  out : T0,
  enc : T1,
) -> OutputStreamWriter {
  let args = m_output_stream_writer__new_charset_encoder.borrow_args(2)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = enc.as_charset_encoder().as_jobject()
  args.set_obj(1, held1)
  let made = m_output_stream_writer__new_charset_encoder.invoke_new(args)
  m_output_stream_writer__new_charset_encoder.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => OutputStreamWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputStreamWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_output_stream_writer__new_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"<init>", b"(Ljava/io/OutputStream;Ljava/lang/String;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#OutputStreamWriter(java.io.OutputStream,%20java.lang.String)>
pub fn[T : IsOutputStream] OutputStreamWriter::new_string(
  out : T,
  charset_name : String,
) -> OutputStreamWriter raise @JniRuntime.JniError {
  let args = m_output_stream_writer__new_string.borrow_args(2)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_string(1, charset_name)
  let made = m_output_stream_writer__new_string.invoke_new(args)
  args.drop_locals()
  m_output_stream_writer__new_string.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => OutputStreamWriter::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_output_stream_writer__write_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"write", b"([CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#write(char[],%20int,%20int)>
pub fn OutputStreamWriter::write_array_char_int_int(
  self : OutputStreamWriter,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_output_stream_writer__write_array_char_int_int.invoke_void_obj_i32_i32(
    self.0,
    cbuf.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
let m_output_stream_writer__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#write(int)>
pub fn OutputStreamWriter::write_int(
  self : OutputStreamWriter,
  c : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_output_stream_writer__write_int.invoke_void_i32(self.0, c)
  @JniRuntime.check_jni()
}

///|
let m_output_stream_writer__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStreamWriter", b"write", b"(Ljava/lang/String;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStreamWriter#write(java.lang.String,%20int,%20int)>
pub fn OutputStreamWriter::write_int_int(
  self : OutputStreamWriter,
  str : String,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  let args = m_output_stream_writer__write_int_int.borrow_args(3)
  args.set_string(0, str)
  args.set_i32(1, off)
  args.set_i32(2, len)
  m_output_stream_writer__write_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_output_stream_writer__write_int_int.release_args()
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] OutputStreamWriter::cast(
  obj : T,
) -> OutputStreamWriter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(char[])>
pub fn OutputStreamWriter::write_array_char(
  self : OutputStreamWriter,
  cbuf : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write_array_char(cbuf)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(java.lang.String)>
pub fn OutputStreamWriter::write(
  self : OutputStreamWriter,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write(str)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#append(char)>
pub fn OutputStreamWriter::append_char(
  self : OutputStreamWriter,
  c : UInt16,
) -> Writer? raise @JniRuntime.JniError {
  self.as_writer().append_char(c)
}
