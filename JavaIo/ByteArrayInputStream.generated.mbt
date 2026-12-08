///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream>
/// java: java.io.ByteArrayInputStream
pub struct ByteArrayInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ByteArrayInputStream with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ByteArrayInputStream with fn from_jobject(
  obj,
) {
  ByteArrayInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for ByteArrayInputStream with fn static_class_name() {
  Some(b"java/io/ByteArrayInputStream")
}

///|
pub impl Eq for ByteArrayInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ByteArrayInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ByteArrayInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ByteArrayInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ByteArrayInputStream with Eq::{equal, not_equal}

///|
pub extend ByteArrayInputStream with Hash::{hash_combine, hash}

///|
pub extend ByteArrayInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for ByteArrayInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ByteArrayInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ByteArrayInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsByteArrayInputStream {
  fn as_byte_array_input_stream(Self) -> ByteArrayInputStream
}

///|
pub impl IsByteArrayInputStream for ByteArrayInputStream with fn as_byte_array_input_stream(
  self,
) {
  self
}

///|
pub extend ByteArrayInputStream with IsByteArrayInputStream::{
  as_byte_array_input_stream,
}

///|
pub impl IsCloseable for ByteArrayInputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend ByteArrayInputStream with IsCloseable::{as_closeable}

///|
pub impl IsInputStream for ByteArrayInputStream with fn as_input_stream(self) {
  InputStream::from_jobject(self.0)
}

///|
pub extend ByteArrayInputStream with IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for ByteArrayInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ByteArrayInputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for ByteArrayInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ByteArrayInputStream with @JavaLang.IsObject::{as_object}

///|
let f_byte_array_input_stream__buf : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ByteArrayInputStream", b"buf", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#buf>
pub fn ByteArrayInputStream::get_buf(
  self : ByteArrayInputStream,
) -> @JniRuntime.JByteArray? {
  match f_byte_array_input_stream__buf.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn ByteArrayInputStream::set_buf(
  self : ByteArrayInputStream,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_byte_array_input_stream__buf.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_byte_array_input_stream__count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ByteArrayInputStream", b"count", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#count>
pub fn ByteArrayInputStream::get_count(self : ByteArrayInputStream) -> Int32 {
  f_byte_array_input_stream__count.get_i32(self.0)
}

///|
pub fn ByteArrayInputStream::set_count(
  self : ByteArrayInputStream,
  value : Int32,
) -> Unit {
  f_byte_array_input_stream__count.set_i32(self.0, value)
}

///|
let f_byte_array_input_stream__mark : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ByteArrayInputStream", b"mark", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#mark>
pub fn ByteArrayInputStream::get_mark(self : ByteArrayInputStream) -> Int32 {
  f_byte_array_input_stream__mark.get_i32(self.0)
}

///|
pub fn ByteArrayInputStream::set_mark(
  self : ByteArrayInputStream,
  value : Int32,
) -> Unit {
  f_byte_array_input_stream__mark.set_i32(self.0, value)
}

///|
let f_byte_array_input_stream__pos : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/ByteArrayInputStream", b"pos", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#pos>
pub fn ByteArrayInputStream::get_pos(self : ByteArrayInputStream) -> Int32 {
  f_byte_array_input_stream__pos.get_i32(self.0)
}

///|
pub fn ByteArrayInputStream::set_pos(
  self : ByteArrayInputStream,
  value : Int32,
) -> Unit {
  f_byte_array_input_stream__pos.set_i32(self.0, value)
}

///|
let m_byte_array_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#available()>
pub fn ByteArrayInputStream::available(self : ByteArrayInputStream) -> Int32 {
  let value = m_byte_array_input_stream__available.invoke_i32_0(self.0)
  value
}

///|
let m_byte_array_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#close()>
pub fn ByteArrayInputStream::close(
  self : ByteArrayInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_byte_array_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_byte_array_input_stream__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#mark(int)>
pub fn ByteArrayInputStream::mark(
  self : ByteArrayInputStream,
  read_ahead_limit : Int32,
) -> Unit {
  m_byte_array_input_stream__mark.invoke_void_i32(self.0, read_ahead_limit)
}

///|
let m_byte_array_input_stream__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#markSupported()>
pub fn ByteArrayInputStream::mark_supported(
  self : ByteArrayInputStream,
) -> Bool {
  let value = m_byte_array_input_stream__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_byte_array_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"<init>", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#ByteArrayInputStream(byte[])>
pub fn ByteArrayInputStream::new(
  buf : @JniRuntime.JByteArray,
) -> ByteArrayInputStream {
  let made = m_byte_array_input_stream__new.invoke_new_obj(buf.as_jobject())
  match made {
    Some(obj) => ByteArrayInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ByteArrayInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_byte_array_input_stream__new_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"<init>", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#ByteArrayInputStream(byte[],%20int,%20int)>
pub fn ByteArrayInputStream::new_int_int(
  buf : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> ByteArrayInputStream {
  let args = m_byte_array_input_stream__new_int_int.borrow_args(3)
  let held0 = buf.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let made = m_byte_array_input_stream__new_int_int.invoke_new(args)
  m_byte_array_input_stream__new_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => ByteArrayInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ByteArrayInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_byte_array_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#read()>
pub fn ByteArrayInputStream::read(self : ByteArrayInputStream) -> Int32 {
  let value = m_byte_array_input_stream__read.invoke_i32_0(self.0)
  value
}

///|
let m_byte_array_input_stream__read_all_bytes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"readAllBytes", b"()[B", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#readAllBytes()>
pub fn ByteArrayInputStream::read_all_bytes(
  self : ByteArrayInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_byte_array_input_stream__read_all_bytes.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
pub fn ByteArrayInputStream::read_all_bytes_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_byte_array_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#read(byte[],%20int,%20int)>
pub fn ByteArrayInputStream::read_array_byte_int_int(
  self : ByteArrayInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 {
  let args = m_byte_array_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_byte_array_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_byte_array_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_byte_array_input_stream__read_n_bytes_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"readNBytes", b"([BII)I", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#readNBytes(byte[],%20int,%20int)>
pub fn ByteArrayInputStream::read_n_bytes_array_byte_int_int(
  self : ByteArrayInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let args = m_byte_array_input_stream__read_n_bytes_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_byte_array_input_stream__read_n_bytes_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_byte_array_input_stream__read_n_bytes_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
pub fn ByteArrayInputStream::read_n_bytes_array_byte_int_int_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_byte_array_input_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#reset()>
pub fn ByteArrayInputStream::reset(self : ByteArrayInputStream) -> Unit {
  m_byte_array_input_stream__reset.invoke_void_0(self.0)
}

///|
let m_byte_array_input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#skip(long)>
pub fn ByteArrayInputStream::skip(
  self : ByteArrayInputStream,
  n : Int64,
) -> Int64 {
  let args = m_byte_array_input_stream__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_byte_array_input_stream__skip.invoke_i64(self.0, args)
  m_byte_array_input_stream__skip.release_args()
  value
}

///|
let m_byte_array_input_stream__transfer_to : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/ByteArrayInputStream", b"transferTo", b"(Ljava/io/OutputStream;)J", false,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/ByteArrayInputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] ByteArrayInputStream::transfer_to(
  self : ByteArrayInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_byte_array_input_stream__transfer_to.invoke_i64_obj(
    self.0,
    out.as_output_stream().as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
pub fn ByteArrayInputStream::transfer_to_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
pub fn[T : @JniRuntime.JavaObject] ByteArrayInputStream::cast(
  obj : T,
) -> ByteArrayInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#read(byte[])>
pub fn ByteArrayInputStream::read_array_byte(
  self : ByteArrayInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_array_byte(b)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn ByteArrayInputStream::read_n_bytes(
  self : ByteArrayInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn ByteArrayInputStream::skip_n_bytes(
  self : ByteArrayInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}
