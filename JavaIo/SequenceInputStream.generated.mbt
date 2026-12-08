///|
/// Docs: <https://developer.android.com/reference/java/io/SequenceInputStream>
/// java: java.io.SequenceInputStream
pub struct SequenceInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SequenceInputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SequenceInputStream with fn from_jobject(
  obj,
) {
  SequenceInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for SequenceInputStream with fn static_class_name() {
  Some(b"java/io/SequenceInputStream")
}

///|
pub impl Eq for SequenceInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SequenceInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SequenceInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SequenceInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SequenceInputStream with Eq::{equal, not_equal}

///|
pub extend SequenceInputStream with Hash::{hash_combine, hash}

///|
pub extend SequenceInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for SequenceInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SequenceInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SequenceInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsSequenceInputStream {
  fn as_sequence_input_stream(Self) -> SequenceInputStream
}

///|
pub impl IsSequenceInputStream for SequenceInputStream with fn as_sequence_input_stream(
  self,
) {
  self
}

///|
pub extend SequenceInputStream with IsSequenceInputStream::{
  as_sequence_input_stream,
}

///|
pub impl IsCloseable for SequenceInputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend SequenceInputStream with IsCloseable::{as_closeable}

///|
pub impl IsInputStream for SequenceInputStream with fn as_input_stream(self) {
  InputStream::from_jobject(self.0)
}

///|
pub extend SequenceInputStream with IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for SequenceInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend SequenceInputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for SequenceInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SequenceInputStream with @JavaLang.IsObject::{as_object}

///|
let m_sequence_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/SequenceInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/SequenceInputStream#available()>
pub fn SequenceInputStream::available(
  self : SequenceInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_sequence_input_stream__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_sequence_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/SequenceInputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/SequenceInputStream#close()>
pub fn SequenceInputStream::close(
  self : SequenceInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_sequence_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_sequence_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/SequenceInputStream", b"<init>", b"(Ljava/util/Enumeration;)V", false,
)

///|
/// signature: (Ljava/util/Enumeration<+Ljava/io/InputStream;>;)V
/// Docs: <https://developer.android.com/reference/java/io/SequenceInputStream#SequenceInputStream(java.util.Enumeration)>
pub fn SequenceInputStream::new(e : @JniRuntime.JObject) -> SequenceInputStream {
  let made = m_sequence_input_stream__new.invoke_new_obj(e.as_jobject())
  match made {
    Some(obj) => SequenceInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SequenceInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sequence_input_stream__new_input_stream_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/SequenceInputStream", b"<init>", b"(Ljava/io/InputStream;Ljava/io/InputStream;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/SequenceInputStream#SequenceInputStream(java.io.InputStream,%20java.io.InputStream)>
pub fn[T0 : IsInputStream, T1 : IsInputStream] SequenceInputStream::new_input_stream_input_stream(
  s1 : T0,
  s2 : T1,
) -> SequenceInputStream {
  let args = m_sequence_input_stream__new_input_stream_input_stream.borrow_args(
    2,
  )
  let held0 = s1.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = s2.as_input_stream().as_jobject()
  args.set_obj(1, held1)
  let made = m_sequence_input_stream__new_input_stream_input_stream.invoke_new(
    args,
  )
  m_sequence_input_stream__new_input_stream_input_stream.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => SequenceInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      SequenceInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_sequence_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/SequenceInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/SequenceInputStream#read()>
pub fn SequenceInputStream::read(
  self : SequenceInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_sequence_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_sequence_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/SequenceInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/SequenceInputStream#read(byte[],%20int,%20int)>
pub fn SequenceInputStream::read_array_byte_int_int(
  self : SequenceInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_sequence_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_sequence_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_sequence_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] SequenceInputStream::cast(
  obj : T,
) -> SequenceInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#read(byte[])>
pub fn SequenceInputStream::read_array_byte(
  self : SequenceInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_array_byte(b)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn SequenceInputStream::read_all_bytes(
  self : SequenceInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn SequenceInputStream::read_n_bytes(
  self : SequenceInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn SequenceInputStream::read_n_bytes_array_byte_int_int(
  self : SequenceInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skip(long)>
pub fn SequenceInputStream::skip(
  self : SequenceInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().skip(n)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn SequenceInputStream::skip_n_bytes(
  self : SequenceInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#mark(int)>
pub fn SequenceInputStream::mark(
  self : SequenceInputStream,
  readlimit : Int32,
) -> Unit {
  self.as_input_stream().mark(readlimit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#reset()>
pub fn SequenceInputStream::reset(
  self : SequenceInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().reset()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#markSupported()>
pub fn SequenceInputStream::mark_supported(self : SequenceInputStream) -> Bool {
  self.as_input_stream().mark_supported()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] SequenceInputStream::transfer_to(
  self : SequenceInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
