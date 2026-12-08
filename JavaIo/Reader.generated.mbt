///|
/// Docs: <https://developer.android.com/reference/java/io/Reader>
/// java: java.io.Reader
pub struct Reader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Reader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Reader with fn from_jobject(obj) {
  Reader(obj)
}

///|
pub impl @JniRuntime.JavaObject for Reader with fn static_class_name() {
  Some(b"java/io/Reader")
}

///|
pub impl Eq for Reader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Reader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Reader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Reader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Reader with Eq::{equal, not_equal}

///|
pub extend Reader with Hash::{hash_combine, hash}

///|
pub extend Reader with Show::{output, to_string}

///|
pub impl @debug.Debug for Reader with fn to_repr(self) {
  @debug.Repr::opaque_("Reader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Reader with @debug.Debug::{to_repr}

///|
pub(open) trait IsReader {
  fn as_reader(Self) -> Reader
}

///|
pub impl IsReader for Reader with fn as_reader(self) {
  self
}

///|
pub extend Reader with IsReader::{as_reader}

///|
pub impl IsCloseable for Reader with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend Reader with IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for Reader with fn as_auto_closeable(self) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Reader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for Reader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Reader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for Reader with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend Reader with @JavaLang.IsReadable::{as_readable}

///|
let f_reader__lock : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/Reader", b"lock", b"Ljava/lang/Object;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#lock>
pub fn Reader::get_lock(self : Reader) -> @JavaLang.Object? {
  match f_reader__lock.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JavaLang.Object::from_jobject(obj))
  }
}

///|
pub fn Reader::set_lock(self : Reader, value : @JavaLang.Object) -> Unit {
  f_reader__lock.set_obj(self.0, Some(value.as_jobject()))
}

///|
let m_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#close()>
pub fn Reader::close(self : Reader) -> Unit raise @JniRuntime.JniError {
  m_reader__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_reader__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#mark(int)>
pub fn Reader::mark(
  self : Reader,
  read_ahead_limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_reader__mark.invoke_void_i32(self.0, read_ahead_limit)
  @JniRuntime.check_jni()
}

///|
let m_reader__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#markSupported()>
pub fn Reader::mark_supported(self : Reader) -> Bool {
  let value = m_reader__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#Reader()>
pub fn Reader::new() -> Reader {
  let made = m_reader__new.invoke_new_0()
  match made {
    Some(obj) => Reader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Reader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_reader__new_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"<init>", b"(Ljava/lang/Object;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#Reader(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Reader::new_object(lock : T) -> Reader {
  let made = m_reader__new_object.invoke_new_obj(lock.as_object().as_jobject())
  match made {
    Some(obj) => Reader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Reader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_reader__null_reader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"nullReader", b"()Ljava/io/Reader;", true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#nullReader()>
pub fn Reader::null_reader() -> Reader? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_reader__null_reader.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(Reader::from_jobject(obj))
  }
}

///|
pub fn Reader::null_reader_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_reader__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read()>
pub fn Reader::read(self : Reader) -> Int32 raise @JniRuntime.JniError {
  let value = m_reader__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_reader__read_array_char : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"read", b"([C)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[])>
pub fn Reader::read_array_char(
  self : Reader,
  cbuf : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_reader__read_array_char.invoke_i32_obj(
    self.0,
    cbuf.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_reader__read_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"read", b"([CII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[],%20int,%20int)>
pub fn Reader::read_array_char_int_int(
  self : Reader,
  arg0 : @JniRuntime.JCharArray,
  arg1 : Int32,
  arg2 : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_reader__read_array_char_int_int.borrow_args(3)
  let held0 = arg0.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, arg1)
  args.set_i32(2, arg2)
  let value = m_reader__read_array_char_int_int.invoke_i32(self.0, args)
  m_reader__read_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_reader__read_char_buffer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"read", b"(Ljava/nio/CharBuffer;)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] Reader::read_char_buffer(
  self : Reader,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_reader__read_char_buffer.invoke_i32_obj(
    self.0,
    target.as_char_buffer().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_reader__ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"ready", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#ready()>
pub fn Reader::ready(self : Reader) -> Bool raise @JniRuntime.JniError {
  let value = m_reader__ready.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_reader__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#reset()>
pub fn Reader::reset(self : Reader) -> Unit raise @JniRuntime.JniError {
  m_reader__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_reader__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#skip(long)>
pub fn Reader::skip(
  self : Reader,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_reader__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_reader__skip.invoke_i64(self.0, args)
  m_reader__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_reader__transfer_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/Reader", b"transferTo", b"(Ljava/io/Writer;)J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#transferTo(java.io.Writer)>
pub fn[T : IsWriter] Reader::transfer_to(
  self : Reader,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_reader__transfer_to.invoke_i64_obj(
    self.0,
    out.as_writer().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn Reader::transfer_to_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] Reader::cast(obj : T) -> Reader? {
  @JniRuntime.cast(obj.as_jobject())
}
