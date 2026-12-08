///|
/// Docs: <https://developer.android.com/reference/java/io/PipedReader>
/// java: java.io.PipedReader
pub struct PipedReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PipedReader with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PipedReader with fn from_jobject(obj) {
  PipedReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for PipedReader with fn static_class_name() {
  Some(b"java/io/PipedReader")
}

///|
pub impl Eq for PipedReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PipedReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PipedReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PipedReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PipedReader with Eq::{equal, not_equal}

///|
pub extend PipedReader with Hash::{hash_combine, hash}

///|
pub extend PipedReader with Show::{output, to_string}

///|
pub impl @debug.Debug for PipedReader with fn to_repr(self) {
  @debug.Repr::opaque_("PipedReader", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend PipedReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsPipedReader {
  fn as_piped_reader(Self) -> PipedReader
}

///|
pub impl IsPipedReader for PipedReader with fn as_piped_reader(self) {
  self
}

///|
pub extend PipedReader with IsPipedReader::{as_piped_reader}

///|
pub impl IsCloseable for PipedReader with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend PipedReader with IsCloseable::{as_closeable}

///|
pub impl IsReader for PipedReader with fn as_reader(self) {
  Reader::from_jobject(self.0)
}

///|
pub extend PipedReader with IsReader::{as_reader}

///|
pub impl @JavaLang.IsAutoCloseable for PipedReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend PipedReader with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for PipedReader with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PipedReader with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaLang.IsReadable for PipedReader with fn as_readable(self) {
  @JavaLang.Readable::from_jobject(self.0)
}

///|
pub extend PipedReader with @JavaLang.IsReadable::{as_readable}

///|
let m_piped_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedReader", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedReader#close()>
pub fn PipedReader::close(
  self : PipedReader,
) -> Unit raise @JniRuntime.JniError {
  m_piped_reader__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_piped_reader__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedReader", b"connect", b"(Ljava/io/PipedWriter;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedReader#connect(java.io.PipedWriter)>
pub fn[T : IsPipedWriter] PipedReader::connect(
  self : PipedReader,
  src : T,
) -> Unit raise @JniRuntime.JniError {
  m_piped_reader__connect.invoke_void_obj(
    self.0,
    src.as_piped_writer().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_piped_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedReader", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedReader#PipedReader()>
pub fn PipedReader::new() -> PipedReader {
  let made = m_piped_reader__new.invoke_new_0()
  match made {
    Some(obj) => PipedReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PipedReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_piped_reader__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedReader", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedReader#PipedReader(int)>
pub fn PipedReader::new_int(pipe_size : Int32) -> PipedReader {
  let made = m_piped_reader__new_int.invoke_new_i32(pipe_size)
  match made {
    Some(obj) => PipedReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PipedReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_piped_reader__new_piped_writer : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedReader", b"<init>", b"(Ljava/io/PipedWriter;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedReader#PipedReader(java.io.PipedWriter)>
pub fn[T : IsPipedWriter] PipedReader::new_piped_writer(
  src : T,
) -> PipedReader raise @JniRuntime.JniError {
  let made = m_piped_reader__new_piped_writer.invoke_new_obj(
    src.as_piped_writer().as_jobject(),
  )
  match made {
    Some(obj) => PipedReader::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_piped_reader__new_piped_writer_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedReader", b"<init>", b"(Ljava/io/PipedWriter;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedReader#PipedReader(java.io.PipedWriter,%20int)>
pub fn[T : IsPipedWriter] PipedReader::new_piped_writer_int(
  src : T,
  pipe_size : Int32,
) -> PipedReader raise @JniRuntime.JniError {
  let args = m_piped_reader__new_piped_writer_int.borrow_args(2)
  let held0 = src.as_piped_writer().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pipe_size)
  let made = m_piped_reader__new_piped_writer_int.invoke_new(args)
  m_piped_reader__new_piped_writer_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PipedReader::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_piped_reader__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedReader", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedReader#read()>
pub fn PipedReader::read(
  self : PipedReader,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_piped_reader__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_piped_reader__read_array_char_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedReader", b"read", b"([CII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedReader#read(char[],%20int,%20int)>
pub fn PipedReader::read_array_char_int_int(
  self : PipedReader,
  cbuf : @JniRuntime.JCharArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_piped_reader__read_array_char_int_int.borrow_args(3)
  let held0 = cbuf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_piped_reader__read_array_char_int_int.invoke_i32(self.0, args)
  m_piped_reader__read_array_char_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_piped_reader__ready : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedReader", b"ready", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedReader#ready()>
pub fn PipedReader::ready(
  self : PipedReader,
) -> Bool raise @JniRuntime.JniError {
  let value = m_piped_reader__ready.invoke_bool_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] PipedReader::cast(obj : T) -> PipedReader? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(java.nio.CharBuffer)>
pub fn[T : @JavaNio.IsCharBuffer] PipedReader::read_char_buffer(
  self : PipedReader,
  target : T,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_char_buffer(target)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#read(char[])>
pub fn PipedReader::read_array_char(
  self : PipedReader,
  cbuf : @JniRuntime.JCharArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_reader().read_array_char(cbuf)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#skip(long)>
pub fn PipedReader::skip(
  self : PipedReader,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().skip(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#markSupported()>
pub fn PipedReader::mark_supported(self : PipedReader) -> Bool {
  self.as_reader().mark_supported()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#mark(int)>
pub fn PipedReader::mark(
  self : PipedReader,
  read_ahead_limit : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_reader().mark(read_ahead_limit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/Reader#reset()>
pub fn PipedReader::reset(
  self : PipedReader,
) -> Unit raise @JniRuntime.JniError {
  self.as_reader().reset()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/Reader#transferTo(java.io.Writer)>
pub fn[T : IsWriter] PipedReader::transfer_to(
  self : PipedReader,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_reader().transfer_to(out)
}
