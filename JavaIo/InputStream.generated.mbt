///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream>
/// java: java.io.InputStream
pub struct InputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for InputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for InputStream with fn from_jobject(obj) {
  InputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for InputStream with fn static_class_name() {
  Some(b"java/io/InputStream")
}

///|
pub impl Eq for InputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for InputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for InputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend InputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend InputStream with Eq::{equal, not_equal}

///|
pub extend InputStream with Hash::{hash_combine, hash}

///|
pub extend InputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for InputStream with fn to_repr(self) {
  @debug.Repr::opaque_("InputStream", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend InputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsInputStream {
  fn as_input_stream(Self) -> InputStream
}

///|
pub impl IsInputStream for InputStream with fn as_input_stream(self) {
  self
}

///|
pub extend InputStream with IsInputStream::{as_input_stream}

///|
pub impl IsCloseable for InputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend InputStream with IsCloseable::{as_closeable}

///|
pub impl @JavaLang.IsAutoCloseable for InputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend InputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for InputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend InputStream with @JavaLang.IsObject::{as_object}

///|
let m_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#available()>
pub fn InputStream::available(
  self : InputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_input_stream__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#close()>
pub fn InputStream::close(
  self : InputStream,
) -> Unit raise @JniRuntime.JniError {
  m_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_input_stream__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#mark(int)>
pub fn InputStream::mark(self : InputStream, readlimit : Int32) -> Unit {
  m_input_stream__mark.invoke_void_i32(self.0, readlimit)
}

///|
let m_input_stream__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#markSupported()>
pub fn InputStream::mark_supported(self : InputStream) -> Bool {
  let value = m_input_stream__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#InputStream()>
pub fn InputStream::new() -> InputStream {
  let made = m_input_stream__new.invoke_new_0()
  match made {
    Some(obj) => InputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      InputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_input_stream__null_input_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"nullInputStream", b"()Ljava/io/InputStream;", true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#nullInputStream()>
pub fn InputStream::null_input_stream() -> InputStream? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_input_stream__null_input_stream.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(InputStream::from_jobject(obj))
  }
}

///|
pub fn InputStream::null_input_stream_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#read()>
pub fn InputStream::read(
  self : InputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_input_stream__read_all_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"readAllBytes", b"()[B", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn InputStream::read_all_bytes(
  self : InputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_input_stream__read_all_bytes.invoke_obj_0(self.0)
  @JniRuntime.check_jni()
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn InputStream::read_all_bytes_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_stream__read_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"read", b"([B)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#read(byte[])>
pub fn InputStream::read_array_byte(
  self : InputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_input_stream__read_array_byte.invoke_i32_obj(
    self.0,
    b.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#read(byte[],%20int,%20int)>
pub fn InputStream::read_array_byte_int_int(
  self : InputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_input_stream__read_array_byte_int_int.invoke_i32(self.0, args)
  m_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_input_stream__read_n_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"readNBytes", b"(I)[B", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn InputStream::read_n_bytes(
  self : InputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_input_stream__read_n_bytes.invoke_obj_i32(self.0, len)
  @JniRuntime.check_jni()
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn InputStream::read_n_bytes_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_stream__read_n_bytes_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"readNBytes", b"([BII)I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn InputStream::read_n_bytes_array_byte_int_int(
  self : InputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_input_stream__read_n_bytes_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_input_stream__read_n_bytes_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_input_stream__read_n_bytes_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn InputStream::read_n_bytes_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_input_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#reset()>
pub fn InputStream::reset(
  self : InputStream,
) -> Unit raise @JniRuntime.JniError {
  m_input_stream__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skip(long)>
pub fn InputStream::skip(
  self : InputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_input_stream__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_input_stream__skip.invoke_i64(self.0, args)
  m_input_stream__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_input_stream__skip_n_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"skipNBytes", b"(J)V", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn InputStream::skip_n_bytes(
  self : InputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  m_input_stream__skip_n_bytes.invoke_void_i64(self.0, n)
  @JniRuntime.check_jni()
}

///|
pub fn InputStream::skip_n_bytes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_input_stream__transfer_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/InputStream", b"transferTo", b"(Ljava/io/OutputStream;)J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] InputStream::transfer_to(
  self : InputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_input_stream__transfer_to.invoke_i64_obj(
    self.0,
    out.as_output_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn InputStream::transfer_to_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] InputStream::cast(obj : T) -> InputStream? {
  @JniRuntime.cast(obj.as_jobject())
}
