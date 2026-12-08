///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter>
/// java: java.io.CharArrayWriter
pub struct CharArrayWriter(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharArrayWriter with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharArrayWriter with fn from_jobject(obj) {
  CharArrayWriter(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharArrayWriter with fn static_class_name() {
  Some(b"java/io/CharArrayWriter")
}

///|
pub impl Eq for CharArrayWriter with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharArrayWriter with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharArrayWriter with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharArrayWriter with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharArrayWriter with Eq::{equal, not_equal}

///|
pub extend CharArrayWriter with Hash::{hash_combine, hash}

///|
pub extend CharArrayWriter with Show::{output, to_string}

///|
pub impl @debug.Debug for CharArrayWriter with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CharArrayWriter",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CharArrayWriter with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharArrayWriter {
  fn as_char_array_writer(Self) -> CharArrayWriter
}

///|
pub impl IsCharArrayWriter for CharArrayWriter with fn as_char_array_writer(
  self,
) {
  self
}

///|
pub extend CharArrayWriter with IsCharArrayWriter::{as_char_array_writer}

///|
pub impl IsCloseable for CharArrayWriter with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend CharArrayWriter with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for CharArrayWriter with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend CharArrayWriter with IsFlushable::{as_flushable}

///|
pub impl IsWriter for CharArrayWriter with fn as_writer(self) {
  Writer::from_jobject(self.0)
}

///|
pub extend CharArrayWriter with IsWriter::{as_writer}

///|
pub impl @JavaLang.IsAppendable for CharArrayWriter with fn as_appendable(self) {
  @JavaLang.Appendable::from_jobject(self.0)
}

///|
pub extend CharArrayWriter with @JavaLang.IsAppendable::{as_appendable}

///|
pub impl @JavaLang.IsAutoCloseable for CharArrayWriter with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CharArrayWriter with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for CharArrayWriter with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CharArrayWriter with @JavaLang.IsObject::{as_object}

///|
let f_char_array_writer__buf : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/CharArrayWriter", b"buf", b"[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#buf>
pub fn CharArrayWriter::get_buf(
  self : CharArrayWriter,
) -> @JniRuntime.JCharArray? {
  match f_char_array_writer__buf.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
pub fn CharArrayWriter::set_buf(
  self : CharArrayWriter,
  value : @JniRuntime.JCharArray,
) -> Unit {
  f_char_array_writer__buf.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_char_array_writer__count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/CharArrayWriter", b"count", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#count>
pub fn CharArrayWriter::get_count(self : CharArrayWriter) -> Int32 {
  f_char_array_writer__count.get_i32(self.0)
}

///|
pub fn CharArrayWriter::set_count(
  self : CharArrayWriter,
  value : Int32,
) -> Unit {
  f_char_array_writer__count.set_i32(self.0, value)
}

///|
let m_char_array_writer__append : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"append", b"(Ljava/lang/CharSequence;)Ljava/io/CharArrayWriter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#append(java.lang.CharSequence)>
pub fn[T : @JavaLang.ToCharSequence] CharArrayWriter::append(
  self : CharArrayWriter,
  csq : T,
) -> CharArrayWriter? {
  let value = m_char_array_writer__append.invoke_obj_obj(
    self.0,
    csq.to_char_sequence(),
  )
  match value {
    None => None
    Some(obj) => Some(CharArrayWriter::from_jobject(obj))
  }
}

///|
let m_char_array_writer__append_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"append", b"(C)Ljava/io/CharArrayWriter;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#append(char)>
pub fn CharArrayWriter::append_char(
  self : CharArrayWriter,
  c : UInt16,
) -> CharArrayWriter? {
  let args = m_char_array_writer__append_char.borrow_args(1)
  args.set_u16(0, c)
  let value = m_char_array_writer__append_char.invoke_obj(self.0, args)
  m_char_array_writer__append_char.release_args()
  match value {
    None => None
    Some(obj) => Some(CharArrayWriter::from_jobject(obj))
  }
}

///|
let m_char_array_writer__append_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"append", b"(Ljava/lang/CharSequence;II)Ljava/io/CharArrayWriter;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#append(java.lang.CharSequence,%20int,%20int)>
pub fn[T : @JavaLang.ToCharSequence] CharArrayWriter::append_int_int(
  self : CharArrayWriter,
  csq : T,
  start : Int32,
  end : Int32,
) -> CharArrayWriter? {
  let args = m_char_array_writer__append_int_int.borrow_args(3)
  let held0 = csq.to_char_sequence()
  args.set_obj(0, held0)
  args.set_i32(1, start)
  args.set_i32(2, end)
  let value = m_char_array_writer__append_int_int.invoke_obj(self.0, args)
  m_char_array_writer__append_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => None
    Some(obj) => Some(CharArrayWriter::from_jobject(obj))
  }
}

///|
let m_char_array_writer__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#close()>
pub fn CharArrayWriter::close(self : CharArrayWriter) -> Unit {
  m_char_array_writer__close.invoke_void_0(self.0)
}

///|
let m_char_array_writer__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#flush()>
pub fn CharArrayWriter::flush(self : CharArrayWriter) -> Unit {
  m_char_array_writer__flush.invoke_void_0(self.0)
}

///|
let m_char_array_writer__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#CharArrayWriter()>
pub fn CharArrayWriter::new() -> CharArrayWriter {
  let made = m_char_array_writer__new.invoke_new_0()
  match made {
    Some(obj) => CharArrayWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharArrayWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_char_array_writer__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#CharArrayWriter(int)>
pub fn CharArrayWriter::new_int(initial_size : Int32) -> CharArrayWriter {
  let made = m_char_array_writer__new_int.invoke_new_i32(initial_size)
  match made {
    Some(obj) => CharArrayWriter::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharArrayWriter::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_char_array_writer__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#reset()>
pub fn CharArrayWriter::reset(self : CharArrayWriter) -> Unit {
  m_char_array_writer__reset.invoke_void_0(self.0)
}

///|
let m_char_array_writer__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"size", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#size()>
pub fn CharArrayWriter::size(self : CharArrayWriter) -> Int32 {
  let value = m_char_array_writer__size.invoke_i32_0(self.0)
  value
}

///|
let m_char_array_writer__to_char_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"toCharArray", b"()[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#toCharArray()>
pub fn CharArrayWriter::to_char_array(
  self : CharArrayWriter,
) -> @JniRuntime.JCharArray? {
  let value = m_char_array_writer__to_char_array.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
let m_char_array_writer__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"toString", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#toString()>
pub fn CharArrayWriter::to_string_(self : CharArrayWriter) -> String? {
  let value = m_char_array_writer__to_string_.invoke_string_0(self.0)
  value
}

///|
let m_char_array_writer__write_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"write", b"([CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#write(char[],%20int,%20int)>
pub fn CharArrayWriter::write_array_char_int_int(
  self : CharArrayWriter,
  c : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Unit {
  m_char_array_writer__write_array_char_int_int.invoke_void_obj_i32_i32(
    self.0,
    c.as_jobject(),
    off,
    len,
  )
}

///|
let m_char_array_writer__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#write(int)>
pub fn CharArrayWriter::write_int(self : CharArrayWriter, c : Int32) -> Unit {
  m_char_array_writer__write_int.invoke_void_i32(self.0, c)
}

///|
let m_char_array_writer__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"write", b"(Ljava/lang/String;II)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#write(java.lang.String,%20int,%20int)>
pub fn CharArrayWriter::write_int_int(
  self : CharArrayWriter,
  str : String,
  off : Int32,
  len : Int32,
) -> Unit {
  let args = m_char_array_writer__write_int_int.borrow_args(3)
  args.set_string(0, str)
  args.set_i32(1, off)
  args.set_i32(2, len)
  m_char_array_writer__write_int_int.invoke_void(self.0, args)
  args.drop_locals()
  m_char_array_writer__write_int_int.release_args()
}

///|
let m_char_array_writer__write_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayWriter", b"writeTo", b"(Ljava/io/Writer;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayWriter#writeTo(java.io.Writer)>
pub fn[T : IsWriter] CharArrayWriter::write_to(
  self : CharArrayWriter,
  out : T,
) -> Unit raise @JniRuntime.JniError {
  m_char_array_writer__write_to.invoke_void_obj(
    self.0,
    out.as_writer().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] CharArrayWriter::cast(
  obj : T,
) -> CharArrayWriter? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(char[])>
pub fn CharArrayWriter::write_array_char(
  self : CharArrayWriter,
  cbuf : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write_array_char(cbuf)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Writer#write(java.lang.String)>
pub fn CharArrayWriter::write(
  self : CharArrayWriter,
  str : String,
) -> Unit raise @JniRuntime.JniError {
  self.as_writer().write(str)
}
