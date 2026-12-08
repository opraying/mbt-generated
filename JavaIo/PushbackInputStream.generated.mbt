///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream>
/// java: java.io.PushbackInputStream
pub struct PushbackInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for PushbackInputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for PushbackInputStream with fn from_jobject(
  obj,
) {
  PushbackInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for PushbackInputStream with fn static_class_name() {
  Some(b"java/io/PushbackInputStream")
}

///|
pub impl Eq for PushbackInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for PushbackInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for PushbackInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend PushbackInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend PushbackInputStream with Eq::{equal, not_equal}

///|
pub extend PushbackInputStream with Hash::{hash_combine, hash}

///|
pub extend PushbackInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for PushbackInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "PushbackInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend PushbackInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsPushbackInputStream {
  fn as_pushback_input_stream(Self) -> PushbackInputStream
}

///|
pub impl IsPushbackInputStream for PushbackInputStream with fn as_pushback_input_stream(
  self,
) {
  self
}

///|
pub extend PushbackInputStream with IsPushbackInputStream::{
  as_pushback_input_stream,
}

///|
pub impl IsCloseable for PushbackInputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend PushbackInputStream with IsCloseable::{as_closeable}

///|
pub impl IsFilterInputStream for PushbackInputStream with fn as_filter_input_stream(
  self,
) {
  FilterInputStream::from_jobject(self.0)
}

///|
pub extend PushbackInputStream with IsFilterInputStream::{
  as_filter_input_stream,
}

///|
pub impl IsInputStream for PushbackInputStream with fn as_input_stream(self) {
  InputStream::from_jobject(self.0)
}

///|
pub extend PushbackInputStream with IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for PushbackInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend PushbackInputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for PushbackInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend PushbackInputStream with @JavaLang.IsObject::{as_object}

///|
let f_pushback_input_stream__buf : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/PushbackInputStream", b"buf", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#buf>
pub fn PushbackInputStream::get_buf(
  self : PushbackInputStream,
) -> @JniRuntime.JByteArray? {
  match f_pushback_input_stream__buf.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn PushbackInputStream::set_buf(
  self : PushbackInputStream,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_pushback_input_stream__buf.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_pushback_input_stream__pos : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/PushbackInputStream", b"pos", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#pos>
pub fn PushbackInputStream::get_pos(self : PushbackInputStream) -> Int32 {
  f_pushback_input_stream__pos.get_i32(self.0)
}

///|
pub fn PushbackInputStream::set_pos(
  self : PushbackInputStream,
  value : Int32,
) -> Unit {
  f_pushback_input_stream__pos.set_i32(self.0, value)
}

///|
let m_pushback_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#available()>
pub fn PushbackInputStream::available(
  self : PushbackInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_pushback_input_stream__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_pushback_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#close()>
pub fn PushbackInputStream::close(
  self : PushbackInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_pushback_input_stream__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#mark(int)>
pub fn PushbackInputStream::mark(
  self : PushbackInputStream,
  readlimit : Int32,
) -> Unit {
  m_pushback_input_stream__mark.invoke_void_i32(self.0, readlimit)
}

///|
let m_pushback_input_stream__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#markSupported()>
pub fn PushbackInputStream::mark_supported(self : PushbackInputStream) -> Bool {
  let value = m_pushback_input_stream__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_pushback_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#PushbackInputStream(java.io.InputStream)>
pub fn[T : IsInputStream] PushbackInputStream::new(
  in_ : T,
) -> PushbackInputStream {
  let made = m_pushback_input_stream__new.invoke_new_obj(
    in_.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => PushbackInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PushbackInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pushback_input_stream__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"<init>", b"(Ljava/io/InputStream;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#PushbackInputStream(java.io.InputStream,%20int)>
pub fn[T : IsInputStream] PushbackInputStream::new_int(
  in_ : T,
  size : Int32,
) -> PushbackInputStream {
  let args = m_pushback_input_stream__new_int.borrow_args(2)
  let held0 = in_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, size)
  let made = m_pushback_input_stream__new_int.invoke_new(args)
  m_pushback_input_stream__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => PushbackInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      PushbackInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_pushback_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#read()>
pub fn PushbackInputStream::read(
  self : PushbackInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_pushback_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_pushback_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#read(byte[],%20int,%20int)>
pub fn PushbackInputStream::read_array_byte_int_int(
  self : PushbackInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_pushback_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_pushback_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_pushback_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_pushback_input_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#reset()>
pub fn PushbackInputStream::reset(
  self : PushbackInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_input_stream__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_pushback_input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#skip(long)>
pub fn PushbackInputStream::skip(
  self : PushbackInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_pushback_input_stream__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_pushback_input_stream__skip.invoke_i64(self.0, args)
  m_pushback_input_stream__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
let m_pushback_input_stream__unread : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"unread", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#unread(byte[])>
pub fn PushbackInputStream::unread(
  self : PushbackInputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_input_stream__unread.invoke_void_obj(self.0, b.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_pushback_input_stream__unread_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"unread", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#unread(int)>
pub fn PushbackInputStream::unread_int(
  self : PushbackInputStream,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_input_stream__unread_int.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

///|
let m_pushback_input_stream__unread_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/PushbackInputStream", b"unread", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/PushbackInputStream#unread(byte[],%20int,%20int)>
pub fn PushbackInputStream::unread_int_int(
  self : PushbackInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_pushback_input_stream__unread_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] PushbackInputStream::cast(
  obj : T,
) -> PushbackInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#read(byte[])>
pub fn PushbackInputStream::read_array_byte(
  self : PushbackInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_filter_input_stream().read_array_byte(b)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn PushbackInputStream::read_all_bytes(
  self : PushbackInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn PushbackInputStream::read_n_bytes(
  self : PushbackInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn PushbackInputStream::read_n_bytes_array_byte_int_int(
  self : PushbackInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn PushbackInputStream::skip_n_bytes(
  self : PushbackInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] PushbackInputStream::transfer_to(
  self : PushbackInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
