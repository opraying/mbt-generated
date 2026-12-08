///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader>
/// java: java.io.FilterReader
pub struct FilterReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for FilterReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for FilterReader with fn from_jobject(obj) {
  FilterReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for FilterReader with fn static_class_name() {
  Some(b"java/io/FilterReader")
}

///|
pub impl Eq for FilterReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for FilterReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for FilterReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend FilterReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend FilterReader with Eq::{equal, not_equal}

///|
pub extend FilterReader with Hash::{hash_combine, hash}

///|
pub extend FilterReader with Show::{output, to_string}

///|
pub impl @debug.Debug for FilterReader with fn to_repr(self) {
  @debug.Repr::opaque_("FilterReader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend FilterReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsFilterReader {
  fn as_filter_reader(Self) -> FilterReader
}

///|
pub impl IsFilterReader for FilterReader with fn as_filter_reader(self) {
  self
}

///|
pub extend FilterReader with IsFilterReader::{as_filter_reader}

///|
pub impl IsCloseable for FilterReader with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend FilterReader with IsCloseable::{as_closeable}

///|
pub impl IsReader for FilterReader with fn as_reader(self) {
  Reader::from_jobject(self.0)
}

///|
pub extend FilterReader with IsReader::{as_reader}

///|
pub impl @JavaLang.IsAutoCloseable for FilterReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend FilterReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for FilterReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend FilterReader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for FilterReader with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend FilterReader with @JavaLang.IsReadable::{as_readable}

///|
let f_filter_reader__in : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/FilterReader", b"in", b"Ljava/io/Reader;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader#in>
pub fn FilterReader::get_in(self : FilterReader) -> Reader? {
  match f_filter_reader__in.get_obj(self.0) {
    None => None
    Some(obj) => Some(Reader::from_jobject(obj))
  }
}

///|
pub fn FilterReader::set_in(self : FilterReader, value : Reader) -> Unit {
  f_filter_reader__in.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_filter_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterReader", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader#close()>
pub fn FilterReader::close(
  self : FilterReader,
) -> Unit raise @JniRuntime.JniError {
  m_filter_reader__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_filter_reader__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterReader", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader#mark(int)>
pub fn FilterReader::mark(
  self : FilterReader,
  read_ahead_limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_filter_reader__mark.invoke_void_i32(self.0, read_ahead_limit)
  @JniRuntime.check_jni()
}

///|
let m_filter_reader__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterReader", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader#markSupported()>
pub fn FilterReader::mark_supported(self : FilterReader) -> Bool {
  let value = m_filter_reader__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_filter_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterReader", b"<init>", b"(Ljava/io/Reader;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader#FilterReader(java.io.Reader)>
pub fn[T : IsReader] FilterReader::new(in_ : T) -> FilterReader {
  let made = m_filter_reader__new.invoke_new_obj(in_.as_reader().as_jobject())
  match made {
    Some(obj) => FilterReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      FilterReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_filter_reader__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterReader", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader#read()>
pub fn FilterReader::read(
  self : FilterReader,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_filter_reader__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_filter_reader__read_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterReader", b"read", b"([CII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader#read(char[],%20int,%20int)>
pub fn FilterReader::read_array_char_int_int(
  self : FilterReader,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_filter_reader__read_array_char_int_int.borrow_args(3)
  let held0 = cbuf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_filter_reader__read_array_char_int_int.invoke_i32(self.0, args)
  m_filter_reader__read_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_filter_reader__ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterReader", b"ready", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader#ready()>
pub fn FilterReader::ready(
  self : FilterReader,
) -> Bool raise @JniRuntime.JniError {
  let value = m_filter_reader__ready.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_filter_reader__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterReader", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader#reset()>
pub fn FilterReader::reset(
  self : FilterReader,
) -> Unit raise @JniRuntime.JniError {
  m_filter_reader__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_filter_reader__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/FilterReader", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterReader#skip(long)>
pub fn FilterReader::skip(
  self : FilterReader,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_filter_reader__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_filter_reader__skip.invoke_i64(self.0, args)
  m_filter_reader__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] FilterReader::cast(obj : T) -> FilterReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] FilterReader::read_char_buffer(
  self : FilterReader,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_char_buffer(target)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[])>
pub fn FilterReader::read_array_char(
  self : FilterReader,
  cbuf : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_array_char(cbuf)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#transferTo(java.io.Writer)>
pub fn[T : IsWriter] FilterReader::transfer_to(
  self : FilterReader,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().transfer_to(out)
}
