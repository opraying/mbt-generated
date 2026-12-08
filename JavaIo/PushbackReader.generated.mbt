///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader>
/// java: java.io.PushbackReader
pub struct PushbackReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PushbackReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PushbackReader with fn from_jobject(obj) {
  PushbackReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for PushbackReader with fn static_class_name() {
  Some(b"java/io/PushbackReader")
}

///|
pub impl Eq for PushbackReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PushbackReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PushbackReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PushbackReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PushbackReader with Eq::{equal, not_equal}

///|
pub extend PushbackReader with Hash::{hash_combine, hash}

///|
pub extend PushbackReader with Show::{output, to_string}

///|
pub impl @debug.Debug for PushbackReader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PushbackReader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PushbackReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsPushbackReader {
  fn as_pushback_reader(Self) -> PushbackReader
}

///|
pub impl IsPushbackReader for PushbackReader with fn as_pushback_reader(self) {
  self
}

///|
pub extend PushbackReader with IsPushbackReader::{as_pushback_reader}

///|
pub impl IsCloseable for PushbackReader with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend PushbackReader with IsCloseable::{as_closeable}

///|
pub impl IsFilterReader for PushbackReader with fn as_filter_reader(self) {
  FilterReader::from_jobject(self.0)
}

///|
pub extend PushbackReader with IsFilterReader::{as_filter_reader}

///|
pub impl IsReader for PushbackReader with fn as_reader(self) {
  Reader::from_jobject(self.0)
}

///|
pub extend PushbackReader with IsReader::{as_reader}

///|
pub impl @JavaLang.IsAutoCloseable for PushbackReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend PushbackReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for PushbackReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PushbackReader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for PushbackReader with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend PushbackReader with @JavaLang.IsReadable::{as_readable}

///|
let m_pushback_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#close()>
pub fn PushbackReader::close(
  self : PushbackReader,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_reader__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_pushback_reader__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#mark(int)>
pub fn PushbackReader::mark(
  self : PushbackReader,
  read_ahead_limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_reader__mark.invoke_void_i32(self.0, read_ahead_limit)
  @JniRuntime.check_jni()
}

///|
let m_pushback_reader__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#markSupported()>
pub fn PushbackReader::mark_supported(self : PushbackReader) -> Bool {
  let value = m_pushback_reader__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_pushback_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"<init>", b"(Ljava/io/Reader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#PushbackReader(java.io.Reader)>
pub fn[T : IsReader] PushbackReader::new(in_ : T) -> PushbackReader {
  let made = m_pushback_reader__new.invoke_new_obj(in_.as_reader().as_jobject())
  match made {
    Some(obj) => PushbackReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PushbackReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pushback_reader__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"<init>", b"(Ljava/io/Reader;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#PushbackReader(java.io.Reader,%20int)>
pub fn[T : IsReader] PushbackReader::new_int(
  in_ : T,
  size : Int32,
) -> PushbackReader {
  let args = m_pushback_reader__new_int.borrow_args(2)
  let held0 = in_.as_reader().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, size)
  let made = m_pushback_reader__new_int.invoke_new(args)
  m_pushback_reader__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PushbackReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PushbackReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pushback_reader__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#read()>
pub fn PushbackReader::read(
  self : PushbackReader,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_pushback_reader__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_pushback_reader__read_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"read", b"([CII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#read(char[],%20int,%20int)>
pub fn PushbackReader::read_array_char_int_int(
  self : PushbackReader,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_pushback_reader__read_array_char_int_int.borrow_args(3)
  let held0 = cbuf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_pushback_reader__read_array_char_int_int.invoke_i32(
    self.0,
    args,
  )
  m_pushback_reader__read_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_pushback_reader__ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"ready", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#ready()>
pub fn PushbackReader::ready(
  self : PushbackReader,
) -> Bool raise @JniRuntime.JniError {
  let value = m_pushback_reader__ready.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_pushback_reader__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#reset()>
pub fn PushbackReader::reset(
  self : PushbackReader,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_reader__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_pushback_reader__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#skip(long)>
pub fn PushbackReader::skip(
  self : PushbackReader,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_pushback_reader__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_pushback_reader__skip.invoke_i64(self.0, args)
  m_pushback_reader__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_pushback_reader__unread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"unread", b"([C)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#unread(char[])>
pub fn PushbackReader::unread(
  self : PushbackReader,
  cbuf : @JniRuntime.JCharArray,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_reader__unread.invoke_void_obj(self.0, cbuf.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_pushback_reader__unread_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"unread", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#unread(int)>
pub fn PushbackReader::unread_int(
  self : PushbackReader,
  c : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_reader__unread_int.invoke_void_i32(self.0, c)
  @JniRuntime.check_jni()
}

///|
let m_pushback_reader__unread_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackReader", b"unread", b"([CII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackReader#unread(char[],%20int,%20int)>
pub fn PushbackReader::unread_int_int(
  self : PushbackReader,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_reader__unread_int_int.invoke_void_obj_i32_i32(
    self.0,
    cbuf.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] PushbackReader::cast(
  obj : T,
) -> PushbackReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] PushbackReader::read_char_buffer(
  self : PushbackReader,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_char_buffer(target)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[])>
pub fn PushbackReader::read_array_char(
  self : PushbackReader,
  cbuf : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_array_char(cbuf)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#transferTo(java.io.Writer)>
pub fn[T : IsWriter] PushbackReader::transfer_to(
  self : PushbackReader,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().transfer_to(out)
}
