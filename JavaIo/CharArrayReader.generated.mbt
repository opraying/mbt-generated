///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader>
/// java: java.io.CharArrayReader
pub struct CharArrayReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CharArrayReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CharArrayReader with fn from_jobject(obj) {
  CharArrayReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for CharArrayReader with fn static_class_name() {
  Some(b"java/io/CharArrayReader")
}

///|
pub impl Eq for CharArrayReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CharArrayReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CharArrayReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CharArrayReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CharArrayReader with Eq::{equal, not_equal}

///|
pub extend CharArrayReader with Hash::{hash_combine, hash}

///|
pub extend CharArrayReader with Show::{output, to_string}

///|
pub impl @debug.Debug for CharArrayReader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CharArrayReader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CharArrayReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsCharArrayReader {
  fn as_char_array_reader(Self) -> CharArrayReader
}

///|
pub impl IsCharArrayReader for CharArrayReader with fn as_char_array_reader(
  self,
) {
  self
}

///|
pub extend CharArrayReader with IsCharArrayReader::{as_char_array_reader}

///|
pub impl IsCloseable for CharArrayReader with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend CharArrayReader with IsCloseable::{as_closeable}

///|
pub impl IsReader for CharArrayReader with fn as_reader(self) {
  Reader::from_jobject(self.0)
}

///|
pub extend CharArrayReader with IsReader::{as_reader}

///|
pub impl @JavaLang.IsAutoCloseable for CharArrayReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CharArrayReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for CharArrayReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CharArrayReader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for CharArrayReader with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend CharArrayReader with @JavaLang.IsReadable::{as_readable}

///|
let f_char_array_reader__buf : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/CharArrayReader", b"buf", b"[C", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#buf>
pub fn CharArrayReader::get_buf(
  self : CharArrayReader,
) -> @JniRuntime.JCharArray? {
  match f_char_array_reader__buf.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JCharArray::from_jobject(obj))
  }
}

///|
pub fn CharArrayReader::set_buf(
  self : CharArrayReader,
  value : @JniRuntime.JCharArray,
) -> Unit {
  f_char_array_reader__buf.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_char_array_reader__count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/CharArrayReader", b"count", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#count>
pub fn CharArrayReader::get_count(self : CharArrayReader) -> Int32 {
  f_char_array_reader__count.get_i32(self.0)
}

///|
pub fn CharArrayReader::set_count(
  self : CharArrayReader,
  value : Int32,
) -> Unit {
  f_char_array_reader__count.set_i32(self.0, value)
}

///|
let f_char_array_reader__marked_pos : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/CharArrayReader", b"markedPos", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#markedPos>
pub fn CharArrayReader::get_marked_pos(self : CharArrayReader) -> Int32 {
  f_char_array_reader__marked_pos.get_i32(self.0)
}

///|
pub fn CharArrayReader::set_marked_pos(
  self : CharArrayReader,
  value : Int32,
) -> Unit {
  f_char_array_reader__marked_pos.set_i32(self.0, value)
}

///|
let f_char_array_reader__pos : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/CharArrayReader", b"pos", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#pos>
pub fn CharArrayReader::get_pos(self : CharArrayReader) -> Int32 {
  f_char_array_reader__pos.get_i32(self.0)
}

///|
pub fn CharArrayReader::set_pos(self : CharArrayReader, value : Int32) -> Unit {
  f_char_array_reader__pos.set_i32(self.0, value)
}

///|
let m_char_array_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#close()>
pub fn CharArrayReader::close(self : CharArrayReader) -> Unit {
  m_char_array_reader__close.invoke_void_0(self.0)
}

///|
let m_char_array_reader__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#mark(int)>
pub fn CharArrayReader::mark(
  self : CharArrayReader,
  read_ahead_limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_char_array_reader__mark.invoke_void_i32(self.0, read_ahead_limit)
  @JniRuntime.check_jni()
}

///|
let m_char_array_reader__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#markSupported()>
pub fn CharArrayReader::mark_supported(self : CharArrayReader) -> Bool {
  let value = m_char_array_reader__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_char_array_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"<init>", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#CharArrayReader(char[])>
pub fn CharArrayReader::new(buf : @JniRuntime.JCharArray) -> CharArrayReader {
  let made = m_char_array_reader__new.invoke_new_obj(buf.as_jobject())
  match made {
    Some(obj) => CharArrayReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharArrayReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_char_array_reader__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"<init>", b"([CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#CharArrayReader(char[],%20int,%20int)>
pub fn CharArrayReader::new_int_int(
  buf : @JniRuntime.JCharArray,
  offset : Int32,
  length : Int32,
) -> CharArrayReader {
  let args = m_char_array_reader__new_int_int.borrow_args(3)
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let made = m_char_array_reader__new_int_int.invoke_new(args)
  m_char_array_reader__new_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => CharArrayReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CharArrayReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_char_array_reader__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#read()>
pub fn CharArrayReader::read(
  self : CharArrayReader,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_char_array_reader__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_char_array_reader__read_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"read", b"([CII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#read(char[],%20int,%20int)>
pub fn CharArrayReader::read_array_char_int_int(
  self : CharArrayReader,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_char_array_reader__read_array_char_int_int.borrow_args(3)
  let held0 = cbuf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_char_array_reader__read_array_char_int_int.invoke_i32(
    self.0,
    args,
  )
  m_char_array_reader__read_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_char_array_reader__read_char_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"read", b"(Ljava/nio/CharBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#read(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] CharArrayReader::read_char_buffer(
  self : CharArrayReader,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_char_array_reader__read_char_buffer.invoke_i32_obj(
    self.0,
    target.as_char_buffer().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_char_array_reader__ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"ready", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#ready()>
pub fn CharArrayReader::ready(
  self : CharArrayReader,
) -> Bool raise @JniRuntime.JniError {
  let value = m_char_array_reader__ready.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_char_array_reader__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#reset()>
pub fn CharArrayReader::reset(
  self : CharArrayReader,
) -> Unit raise @JniRuntime.JniError {
  m_char_array_reader__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_char_array_reader__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/CharArrayReader", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/CharArrayReader#skip(long)>
pub fn CharArrayReader::skip(
  self : CharArrayReader,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_char_array_reader__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_char_array_reader__skip.invoke_i64(self.0, args)
  m_char_array_reader__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CharArrayReader::cast(
  obj : T,
) -> CharArrayReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[])>
pub fn CharArrayReader::read_array_char(
  self : CharArrayReader,
  cbuf : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_array_char(cbuf)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#transferTo(java.io.Writer)>
pub fn[T : IsWriter] CharArrayReader::transfer_to(
  self : CharArrayReader,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().transfer_to(out)
}
