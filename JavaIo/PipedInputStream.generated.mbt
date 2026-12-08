///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream>
/// java: java.io.PipedInputStream
pub struct PipedInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PipedInputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PipedInputStream with fn from_jobject(obj) {
  PipedInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for PipedInputStream with fn static_class_name() {
  Some(b"java/io/PipedInputStream")
}

///|
pub impl Eq for PipedInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PipedInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PipedInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PipedInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PipedInputStream with Eq::{equal, not_equal}

///|
pub extend PipedInputStream with Hash::{hash_combine, hash}

///|
pub extend PipedInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for PipedInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PipedInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PipedInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsPipedInputStream {
  fn as_piped_input_stream(Self) -> PipedInputStream
}

///|
pub impl IsPipedInputStream for PipedInputStream with fn as_piped_input_stream(
  self,
) {
  self
}

///|
pub extend PipedInputStream with IsPipedInputStream::{as_piped_input_stream}

///|
pub impl IsCloseable for PipedInputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend PipedInputStream with IsCloseable::{as_closeable}

///|
pub impl IsInputStream for PipedInputStream with fn as_input_stream(self) {
  InputStream::from_jobject(self.0)
}

///|
pub extend PipedInputStream with IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for PipedInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend PipedInputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for PipedInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PipedInputStream with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#PIPE_SIZE>
pub const PipedInputStream_PIPE_SIZE : Int32 = 1024

///|
let f_piped_input_stream__buffer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/PipedInputStream", b"buffer", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#buffer>
pub fn PipedInputStream::get_buffer(
  self : PipedInputStream,
) -> @JniRuntime.JByteArray? {
  match f_piped_input_stream__buffer.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn PipedInputStream::set_buffer(
  self : PipedInputStream,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_piped_input_stream__buffer.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_piped_input_stream__in : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/PipedInputStream", b"in", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#in>
pub fn PipedInputStream::get_in(self : PipedInputStream) -> Int32 {
  f_piped_input_stream__in.get_i32(self.0)
}

///|
pub fn PipedInputStream::set_in(self : PipedInputStream, value : Int32) -> Unit {
  f_piped_input_stream__in.set_i32(self.0, value)
}

///|
let f_piped_input_stream__out : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/PipedInputStream", b"out", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#out>
pub fn PipedInputStream::get_out(self : PipedInputStream) -> Int32 {
  f_piped_input_stream__out.get_i32(self.0)
}

///|
pub fn PipedInputStream::set_out(
  self : PipedInputStream,
  value : Int32,
) -> Unit {
  f_piped_input_stream__out.set_i32(self.0, value)
}

///|
let m_piped_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#available()>
pub fn PipedInputStream::available(
  self : PipedInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_piped_input_stream__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_piped_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedInputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#close()>
pub fn PipedInputStream::close(
  self : PipedInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_piped_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_piped_input_stream__connect : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedInputStream", b"connect", b"(Ljava/io/PipedOutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#connect(java.io.PipedOutputStream)>
pub fn[T : IsPipedOutputStream] PipedInputStream::connect(
  self : PipedInputStream,
  src : T,
) -> Unit raise @JniRuntime.JniError {
  m_piped_input_stream__connect.invoke_void_obj(
    self.0,
    src.as_piped_output_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_piped_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedInputStream", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#PipedInputStream()>
pub fn PipedInputStream::new() -> PipedInputStream {
  let made = m_piped_input_stream__new.invoke_new_0()
  match made {
    Some(obj) => PipedInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PipedInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_piped_input_stream__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedInputStream", b"<init>", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#PipedInputStream(int)>
pub fn PipedInputStream::new_int(pipe_size : Int32) -> PipedInputStream {
  let made = m_piped_input_stream__new_int.invoke_new_i32(pipe_size)
  match made {
    Some(obj) => PipedInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PipedInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_piped_input_stream__new_piped_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedInputStream", b"<init>", b"(Ljava/io/PipedOutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#PipedInputStream(java.io.PipedOutputStream)>
pub fn[T : IsPipedOutputStream] PipedInputStream::new_piped_output_stream(
  src : T,
) -> PipedInputStream raise @JniRuntime.JniError {
  let made = m_piped_input_stream__new_piped_output_stream.invoke_new_obj(
    src.as_piped_output_stream().as_jobject(),
  )
  match made {
    Some(obj) => PipedInputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_piped_input_stream__new_piped_output_stream_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedInputStream", b"<init>", b"(Ljava/io/PipedOutputStream;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#PipedInputStream(java.io.PipedOutputStream,%20int)>
pub fn[T : IsPipedOutputStream] PipedInputStream::new_piped_output_stream_int(
  src : T,
  pipe_size : Int32,
) -> PipedInputStream raise @JniRuntime.JniError {
  let args = m_piped_input_stream__new_piped_output_stream_int.borrow_args(2)
  let held0 = src.as_piped_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, pipe_size)
  let made = m_piped_input_stream__new_piped_output_stream_int.invoke_new(args)
  m_piped_input_stream__new_piped_output_stream_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PipedInputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_piped_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#read()>
pub fn PipedInputStream::read(
  self : PipedInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_piped_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_piped_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#read(byte[],%20int,%20int)>
pub fn PipedInputStream::read_array_byte_int_int(
  self : PipedInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_piped_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_piped_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_piped_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_piped_input_stream__receive : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PipedInputStream", b"receive", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PipedInputStream#receive(int)>
pub fn PipedInputStream::receive(
  self : PipedInputStream,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_piped_input_stream__receive.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] PipedInputStream::cast(
  obj : T,
) -> PipedInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#read(byte[])>
pub fn PipedInputStream::read_array_byte(
  self : PipedInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_array_byte(b)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn PipedInputStream::read_all_bytes(
  self : PipedInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn PipedInputStream::read_n_bytes(
  self : PipedInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn PipedInputStream::read_n_bytes_array_byte_int_int(
  self : PipedInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skip(long)>
pub fn PipedInputStream::skip(
  self : PipedInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().skip(n)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn PipedInputStream::skip_n_bytes(
  self : PipedInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#mark(int)>
pub fn PipedInputStream::mark(
  self : PipedInputStream,
  readlimit : Int32,
) -> Unit {
  self.as_input_stream().mark(readlimit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#reset()>
pub fn PipedInputStream::reset(
  self : PipedInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().reset()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#markSupported()>
pub fn PipedInputStream::mark_supported(self : PipedInputStream) -> Bool {
  self.as_input_stream().mark_supported()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] PipedInputStream::transfer_to(
  self : PipedInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
