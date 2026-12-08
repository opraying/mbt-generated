///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter>
/// java: java.io.StringWriter
pub struct StringWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringWriter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringWriter with fn from_jobject(obj) {
  StringWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringWriter with fn static_class_name() {
  Some(b"java/io/StringWriter")
}

///|
pub impl Eq for StringWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringWriter with Eq::{equal, not_equal}

///|
pub extend StringWriter with Hash::{hash_combine, hash}

///|
pub extend StringWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for StringWriter with fn to_repr(self) {
  @debug.Repr::opaque_("StringWriter", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StringWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringWriter {
  fn as_string_writer(Self) -> StringWriter
}

///|
pub impl IsStringWriter for StringWriter with fn as_string_writer(self) {
  self
}

///|
pub extend StringWriter with IsStringWriter::{as_string_writer}

///|
pub impl IsCloseable for StringWriter with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend StringWriter with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for StringWriter with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend StringWriter with IsFlushable::{as_flushable}

///|
pub impl IsWriter for StringWriter with fn as_writer(self) {
  Writer::from_jobject(self.0)
}

///|
pub extend StringWriter with IsWriter::{as_writer}

///|
pub impl @JavaLang.IsAppendable for StringWriter with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend StringWriter with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsAutoCloseable for StringWriter with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend StringWriter with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for StringWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StringWriter with @JavaLang.IsObject::{as_object}

///|
let m_string_writer__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"append", b"(Ljava/lang/CharSequence;)Ljava/io/StringWriter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] StringWriter::append(
  self : StringWriter,
  csq : T,
) -> StringWriter? {
  let value = m_string_writer__append.invoke_obj_obj(
    self.0,
    csq.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(StringWriter::from_jobject(obj))
  }
}

///|
let m_string_writer__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"append", b"(C)Ljava/io/StringWriter;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#append(char)>
pub fn StringWriter::append_char(
  self : StringWriter,
  c : UInt16,
) -> StringWriter? {
  let args = m_string_writer__append_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_string_writer__append_char.invoke_obj(self.0, args)
  m_string_writer__append_char.release_args()
  match value {
    None => None
    Some(obj) => Some(StringWriter::from_jobject(obj))
  }
}

///|
let m_string_writer__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"append", b"(Ljava/lang/CharSequence;II)Ljava/io/StringWriter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] StringWriter::append_int_int(
  self : StringWriter,
  csq : T,
  start : Int32,
  end : Int32,
) -> StringWriter? {
  let args = m_string_writer__append_int_int.borrow_args(3)
  let held0 = csq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_string_writer__append_int_int.invoke_obj(self.0, args)
  m_string_writer__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(StringWriter::from_jobject(obj))
  }
}

///|
let m_string_writer__buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"getBuffer", b"()Ljava/lang/StringBuffer;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#getBuffer()>
pub fn StringWriter::buffer(self : StringWriter) -> @JavaLang.StringBuffer? {
  let value = m_string_writer__buffer.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaLang.StringBuffer::from_jobject(obj))
  }
}

///|
let m_string_writer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#close()>
pub fn StringWriter::close(
  self : StringWriter,
) -> Unit raise @JniRuntime.JniError {
  m_string_writer__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_string_writer__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#flush()>
pub fn StringWriter::flush(self : StringWriter) -> Unit {
  m_string_writer__flush.invoke_void_0(self.0)
}

///|
let m_string_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#StringWriter()>
pub fn StringWriter::new() -> StringWriter {
  let made = m_string_writer__new.invoke_new_0()
  match made {
    Some(obj) => StringWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_writer__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#StringWriter(int)>
pub fn StringWriter::new_int(initial_size : Int32) -> StringWriter {
  let made = m_string_writer__new_int.invoke_new_i32(initial_size)
  match made {
    Some(obj) => StringWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_writer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#toString()>
pub fn StringWriter::to_string_(self : StringWriter) -> String? {
  let value = m_string_writer__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_string_writer__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"write", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#write(java.lang.String)>
pub fn StringWriter::write(self : StringWriter, str : String) -> Unit {
  let args = m_string_writer__write.borrow_args(1)
  args.set_string(0, str)
  m_string_writer__write.invoke_void(self.0, args)
  args.drop_locals()
  m_string_writer__write.release_args()
}

///|
let m_string_writer__write_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"write", b"([CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#write(char[],%20int,%20int)>
pub fn StringWriter::write_array_char_int_int(
  self : StringWriter,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Unit {
  m_string_writer__write_array_char_int_int.invoke_void_obj_i32_i32(
    self.0,
    cbuf.as_jobject(),
    off,
    len,
  )
}

///|
let m_string_writer__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#write(int)>
pub fn StringWriter::write_int(self : StringWriter, c : Int32) -> Unit {
  m_string_writer__write_int.invoke_void_i32(self.0, c)
}

///|
let m_string_writer__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringWriter", b"write", b"(Ljava/lang/String;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringWriter#write(java.lang.String,%20int,%20int)>
pub fn StringWriter::write_int_int(
  self : StringWriter,
  str : String,
  off : Int32,
  len : Int32,
) -> Unit {
  let args = m_string_writer__write_int_int.borrow_args(3)
  args.set_string(0, str)
  args.set_i32(1, off)
  args.set_i32(2, len)
  m_string_writer__write_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_string_writer__write_int_int.release_args()
}

///|
pub fn[T : @JniRuntime.JavaObject] StringWriter::cast(obj : T) -> StringWriter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(char[])>
pub fn StringWriter::write_array_char(
  self : StringWriter,
  cbuf : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write_array_char(cbuf)
}
