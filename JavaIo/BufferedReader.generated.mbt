///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader>
/// java: java.io.BufferedReader
pub struct BufferedReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BufferedReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BufferedReader with fn from_jobject(obj) {
  BufferedReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for BufferedReader with fn static_class_name() {
  Some(b"java/io/BufferedReader")
}

///|
pub impl Eq for BufferedReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BufferedReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BufferedReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BufferedReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BufferedReader with Eq::{equal, not_equal}

///|
pub extend BufferedReader with Hash::{hash_combine, hash}

///|
pub extend BufferedReader with Show::{output, to_string}

///|
pub impl @debug.Debug for BufferedReader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BufferedReader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BufferedReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsBufferedReader {
  fn as_buffered_reader(Self) -> BufferedReader
}

///|
pub impl IsBufferedReader for BufferedReader with fn as_buffered_reader(self) {
  self
}

///|
pub extend BufferedReader with IsBufferedReader::{as_buffered_reader}

///|
pub impl IsCloseable for BufferedReader with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend BufferedReader with IsCloseable::{as_closeable}

///|
pub impl IsReader for BufferedReader with fn as_reader(self) {
  Reader::from_jobject(self.0)
}

///|
pub extend BufferedReader with IsReader::{as_reader}

///|
pub impl @JavaLang.IsAutoCloseable for BufferedReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend BufferedReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for BufferedReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BufferedReader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for BufferedReader with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend BufferedReader with @JavaLang.IsReadable::{as_readable}

///|
let m_buffered_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#close()>
pub fn BufferedReader::close(
  self : BufferedReader,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_reader__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_buffered_reader__lines : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"lines", b"()Ljava/util/stream/Stream;", false,
)

///|
/// signature: ()Ljava/util/stream/Stream<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#lines()>
pub fn BufferedReader::lines(
  self : BufferedReader,
) -> @JavaUtilStream.Stream[@JavaLang.JString]? {
  let value = m_buffered_reader__lines.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JavaUtilStream.Stream::from_jobject(obj))
  }
}

///|
let m_buffered_reader__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#mark(int)>
pub fn BufferedReader::mark(
  self : BufferedReader,
  read_ahead_limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_reader__mark.invoke_void_i32(self.0, read_ahead_limit)
  @JniRuntime.check_jni()
}

///|
let m_buffered_reader__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#markSupported()>
pub fn BufferedReader::mark_supported(self : BufferedReader) -> Bool {
  let value = m_buffered_reader__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_buffered_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"<init>", b"(Ljava/io/Reader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#BufferedReader(java.io.Reader)>
pub fn[T : IsReader] BufferedReader::new(in_ : T) -> BufferedReader {
  let made = m_buffered_reader__new.invoke_new_obj(in_.as_reader().as_jobject())
  match made {
    Some(obj) => BufferedReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BufferedReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_buffered_reader__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"<init>", b"(Ljava/io/Reader;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#BufferedReader(java.io.Reader,%20int)>
pub fn[T : IsReader] BufferedReader::new_int(
  in_ : T,
  sz : Int32,
) -> BufferedReader {
  let args = m_buffered_reader__new_int.borrow_args(2)
  let held0 = in_.as_reader().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, sz)
  let made = m_buffered_reader__new_int.invoke_new(args)
  m_buffered_reader__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => BufferedReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BufferedReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_buffered_reader__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#read()>
pub fn BufferedReader::read(
  self : BufferedReader,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_buffered_reader__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_buffered_reader__read_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"read", b"([CII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#read(char[],%20int,%20int)>
pub fn BufferedReader::read_array_char_int_int(
  self : BufferedReader,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_buffered_reader__read_array_char_int_int.borrow_args(3)
  let held0 = cbuf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_buffered_reader__read_array_char_int_int.invoke_i32(
    self.0,
    args,
  )
  m_buffered_reader__read_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_buffered_reader__read_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"readLine", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#readLine()>
pub fn BufferedReader::read_line(
  self : BufferedReader,
) -> String? raise @JniRuntime.JniError {
  let value = m_buffered_reader__read_line.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_buffered_reader__ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"ready", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#ready()>
pub fn BufferedReader::ready(
  self : BufferedReader,
) -> Bool raise @JniRuntime.JniError {
  let value = m_buffered_reader__ready.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_buffered_reader__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#reset()>
pub fn BufferedReader::reset(
  self : BufferedReader,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_reader__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_buffered_reader__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedReader", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#skip(long)>
pub fn BufferedReader::skip(
  self : BufferedReader,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_buffered_reader__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_buffered_reader__skip.invoke_i64(self.0, args)
  m_buffered_reader__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BufferedReader::cast(
  obj : T,
) -> BufferedReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] BufferedReader::read_char_buffer(
  self : BufferedReader,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_char_buffer(target)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[])>
pub fn BufferedReader::read_array_char(
  self : BufferedReader,
  cbuf : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_array_char(cbuf)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#transferTo(java.io.Writer)>
pub fn[T : IsWriter] BufferedReader::transfer_to(
  self : BufferedReader,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().transfer_to(out)
}
