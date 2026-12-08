///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader>
/// java: java.io.LineNumberReader
pub struct LineNumberReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LineNumberReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LineNumberReader with fn from_jobject(obj) {
  LineNumberReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for LineNumberReader with fn static_class_name() {
  Some(b"java/io/LineNumberReader")
}

///|
pub impl Eq for LineNumberReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LineNumberReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LineNumberReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LineNumberReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LineNumberReader with Eq::{equal, not_equal}

///|
pub extend LineNumberReader with Hash::{hash_combine, hash}

///|
pub extend LineNumberReader with Show::{output, to_string}

///|
pub impl @debug.Debug for LineNumberReader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LineNumberReader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LineNumberReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsLineNumberReader {
  fn as_line_number_reader(Self) -> LineNumberReader
}

///|
pub impl IsLineNumberReader for LineNumberReader with fn as_line_number_reader(
  self,
) {
  self
}

///|
pub extend LineNumberReader with IsLineNumberReader::{as_line_number_reader}

///|
pub impl IsBufferedReader for LineNumberReader with fn as_buffered_reader(self) {
  BufferedReader::from_jobject(self.0)
}

///|
pub extend LineNumberReader with IsBufferedReader::{as_buffered_reader}

///|
pub impl IsCloseable for LineNumberReader with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend LineNumberReader with IsCloseable::{as_closeable}

///|
pub impl IsReader for LineNumberReader with fn as_reader(self) {
  Reader::from_jobject(self.0)
}

///|
pub extend LineNumberReader with IsReader::{as_reader}

///|
pub impl @JavaLang.IsAutoCloseable for LineNumberReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend LineNumberReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for LineNumberReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LineNumberReader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for LineNumberReader with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend LineNumberReader with @JavaLang.IsReadable::{as_readable}

///|
let m_line_number_reader__line_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberReader", b"getLineNumber", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader#getLineNumber()>
pub fn LineNumberReader::line_number(self : LineNumberReader) -> Int32 {
  let value = m_line_number_reader__line_number.invoke_i32_0(self.0)
  value
}

///|
let m_line_number_reader__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberReader", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader#mark(int)>
pub fn LineNumberReader::mark(
  self : LineNumberReader,
  read_ahead_limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_line_number_reader__mark.invoke_void_i32(self.0, read_ahead_limit)
  @JniRuntime.check_jni()
}

///|
let m_line_number_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberReader", b"<init>", b"(Ljava/io/Reader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader#LineNumberReader(java.io.Reader)>
pub fn[T : IsReader] LineNumberReader::new(in_ : T) -> LineNumberReader {
  let made = m_line_number_reader__new.invoke_new_obj(
    in_.as_reader().as_jobject(),
  )
  match made {
    Some(obj) => LineNumberReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LineNumberReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_line_number_reader__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberReader", b"<init>", b"(Ljava/io/Reader;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader#LineNumberReader(java.io.Reader,%20int)>
pub fn[T : IsReader] LineNumberReader::new_int(
  in_ : T,
  sz : Int32,
) -> LineNumberReader {
  let args = m_line_number_reader__new_int.borrow_args(2)
  let held0 = in_.as_reader().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, sz)
  let made = m_line_number_reader__new_int.invoke_new(args)
  m_line_number_reader__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => LineNumberReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LineNumberReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_line_number_reader__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberReader", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader#read()>
pub fn LineNumberReader::read(
  self : LineNumberReader,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_line_number_reader__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_line_number_reader__read_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberReader", b"read", b"([CII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader#read(char[],%20int,%20int)>
pub fn LineNumberReader::read_array_char_int_int(
  self : LineNumberReader,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_line_number_reader__read_array_char_int_int.borrow_args(3)
  let held0 = cbuf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_line_number_reader__read_array_char_int_int.invoke_i32(
    self.0,
    args,
  )
  m_line_number_reader__read_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_line_number_reader__read_line : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberReader", b"readLine", b"()Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader#readLine()>
pub fn LineNumberReader::read_line(
  self : LineNumberReader,
) -> String? raise @JniRuntime.JniError {
  let value = m_line_number_reader__read_line.invoke_string_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_line_number_reader__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberReader", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader#reset()>
pub fn LineNumberReader::reset(
  self : LineNumberReader,
) -> Unit raise @JniRuntime.JniError {
  m_line_number_reader__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_line_number_reader__set_line_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberReader", b"setLineNumber", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader#setLineNumber(int)>
pub fn LineNumberReader::set_line_number(
  self : LineNumberReader,
  line_number : Int32,
) -> Unit {
  m_line_number_reader__set_line_number.invoke_void_i32(self.0, line_number)
}

///|
let m_line_number_reader__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberReader", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberReader#skip(long)>
pub fn LineNumberReader::skip(
  self : LineNumberReader,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_line_number_reader__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_line_number_reader__skip.invoke_i64(self.0, args)
  m_line_number_reader__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LineNumberReader::cast(
  obj : T,
) -> LineNumberReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#ready()>
pub fn LineNumberReader::ready(
  self : LineNumberReader,
) -> Bool raise @JniRuntime.JniError {
  self.as_buffered_reader().ready()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#markSupported()>
pub fn LineNumberReader::mark_supported(self : LineNumberReader) -> Bool {
  self.as_buffered_reader().mark_supported()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#close()>
pub fn LineNumberReader::close(
  self : LineNumberReader,
) -> Unit raise @JniRuntime.JniError {
  self.as_buffered_reader().close()
}

///|
/// signature: ()Ljava/util/stream/Stream<Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/java/io/BufferedReader#lines()>
pub fn LineNumberReader::lines(
  self : LineNumberReader,
) -> @JavaUtilStream.Stream[@JavaLang.JString]? {
  self.as_buffered_reader().lines()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] LineNumberReader::read_char_buffer(
  self : LineNumberReader,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_char_buffer(target)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[])>
pub fn LineNumberReader::read_array_char(
  self : LineNumberReader,
  cbuf : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_array_char(cbuf)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#transferTo(java.io.Writer)>
pub fn[T : IsWriter] LineNumberReader::transfer_to(
  self : LineNumberReader,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().transfer_to(out)
}
