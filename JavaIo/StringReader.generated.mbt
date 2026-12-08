///|
/// Docs: <https://developer.android.com/reference/java/io/StringReader>
/// java: java.io.StringReader
pub struct StringReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringReader with fn from_jobject(obj) {
  StringReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringReader with fn static_class_name() {
  Some(b"java/io/StringReader")
}

///|
pub impl Eq for StringReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringReader with Eq::{equal, not_equal}

///|
pub extend StringReader with Hash::{hash_combine, hash}

///|
pub extend StringReader with Show::{output, to_string}

///|
pub impl @debug.Debug for StringReader with fn to_repr(self) {
  @debug.Repr::opaque_("StringReader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend StringReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringReader {
  fn as_string_reader(Self) -> StringReader
}

///|
pub impl IsStringReader for StringReader with fn as_string_reader(self) {
  self
}

///|
pub extend StringReader with IsStringReader::{as_string_reader}

///|
pub impl IsCloseable for StringReader with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend StringReader with IsCloseable::{as_closeable}

///|
pub impl IsReader for StringReader with fn as_reader(self) {
  Reader::from_jobject(self.0)
}

///|
pub extend StringReader with IsReader::{as_reader}

///|
pub impl @JavaLang.IsAutoCloseable for StringReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend StringReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for StringReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StringReader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for StringReader with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend StringReader with @JavaLang.IsReadable::{as_readable}

///|
let m_string_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringReader", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringReader#close()>
pub fn StringReader::close(self : StringReader) -> Unit {
  m_string_reader__close.invoke_void_0(self.0)
}

///|
let m_string_reader__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringReader", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringReader#mark(int)>
pub fn StringReader::mark(
  self : StringReader,
  read_ahead_limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_string_reader__mark.invoke_void_i32(self.0, read_ahead_limit)
  @JniRuntime.check_jni()
}

///|
let m_string_reader__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringReader", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringReader#markSupported()>
pub fn StringReader::mark_supported(self : StringReader) -> Bool {
  let value = m_string_reader__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_string_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringReader", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringReader#StringReader(java.lang.String)>
pub fn StringReader::new(s : String) -> StringReader {
  let args = m_string_reader__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_string_reader__new.invoke_new(args)
  args.drop_locals()
  m_string_reader__new.release_args()
  match made {
    Some(obj) => StringReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_reader__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringReader", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringReader#read()>
pub fn StringReader::read(
  self : StringReader,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_string_reader__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_string_reader__read_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringReader", b"read", b"([CII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringReader#read(char[],%20int,%20int)>
pub fn StringReader::read_array_char_int_int(
  self : StringReader,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_string_reader__read_array_char_int_int.borrow_args(3)
  let held0 = cbuf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_string_reader__read_array_char_int_int.invoke_i32(self.0, args)
  m_string_reader__read_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_string_reader__ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringReader", b"ready", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringReader#ready()>
pub fn StringReader::ready(
  self : StringReader,
) -> Bool raise @JniRuntime.JniError {
  let value = m_string_reader__ready.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_string_reader__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringReader", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringReader#reset()>
pub fn StringReader::reset(
  self : StringReader,
) -> Unit raise @JniRuntime.JniError {
  m_string_reader__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_string_reader__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringReader", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringReader#skip(long)>
pub fn StringReader::skip(
  self : StringReader,
  ns : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_string_reader__skip.borrow_args(1)
  args.set_i64(0, ns)
  let value = m_string_reader__skip.invoke_i64(self.0, args)
  m_string_reader__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StringReader::cast(obj : T) -> StringReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] StringReader::read_char_buffer(
  self : StringReader,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_char_buffer(target)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[])>
pub fn StringReader::read_array_char(
  self : StringReader,
  cbuf : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_array_char(cbuf)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#transferTo(java.io.Writer)>
pub fn[T : IsWriter] StringReader::transfer_to(
  self : StringReader,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().transfer_to(out)
}
