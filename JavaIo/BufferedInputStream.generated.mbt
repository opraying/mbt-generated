///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream>
/// java: java.io.BufferedInputStream
pub struct BufferedInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BufferedInputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BufferedInputStream with fn from_jobject(
  obj,
) {
  BufferedInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for BufferedInputStream with fn static_class_name() {
  Some(b"java/io/BufferedInputStream")
}

///|
pub impl Eq for BufferedInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BufferedInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BufferedInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BufferedInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BufferedInputStream with Eq::{equal, not_equal}

///|
pub extend BufferedInputStream with Hash::{hash_combine, hash}

///|
pub extend BufferedInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for BufferedInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BufferedInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BufferedInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsBufferedInputStream {
  fn as_buffered_input_stream(Self) -> BufferedInputStream
}

///|
pub impl IsBufferedInputStream for BufferedInputStream with fn as_buffered_input_stream(
  self,
) {
  self
}

///|
pub extend BufferedInputStream with IsBufferedInputStream::{
  as_buffered_input_stream,
}

///|
pub impl IsCloseable for BufferedInputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend BufferedInputStream with IsCloseable::{as_closeable}

///|
pub impl IsFilterInputStream for BufferedInputStream with fn as_filter_input_stream(
  self,
) {
  FilterInputStream::from_jobject(self.0)
}

///|
pub extend BufferedInputStream with IsFilterInputStream::{
  as_filter_input_stream,
}

///|
pub impl IsInputStream for BufferedInputStream with fn as_input_stream(self) {
  InputStream::from_jobject(self.0)
}

///|
pub extend BufferedInputStream with IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for BufferedInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend BufferedInputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for BufferedInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BufferedInputStream with @JavaLang.IsObject::{as_object}

///|
let f_buffered_input_stream__buf : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/BufferedInputStream", b"buf", b"[B", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#buf>
pub fn BufferedInputStream::get_buf(
  self : BufferedInputStream,
) -> @JniRuntime.JByteArray? {
  match f_buffered_input_stream__buf.get_obj(self.0) {
    None => None
    Some(obj) => Some(@JniRuntime.JByteArray::from_jobject(obj))
  }
}

///|
pub fn BufferedInputStream::set_buf(
  self : BufferedInputStream,
  value : @JniRuntime.JByteArray,
) -> Unit {
  f_buffered_input_stream__buf.set_obj(self.0, Some(value.as_jobject()))
}

///|
let f_buffered_input_stream__count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/BufferedInputStream", b"count", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#count>
pub fn BufferedInputStream::get_count(self : BufferedInputStream) -> Int32 {
  f_buffered_input_stream__count.get_i32(self.0)
}

///|
pub fn BufferedInputStream::set_count(
  self : BufferedInputStream,
  value : Int32,
) -> Unit {
  f_buffered_input_stream__count.set_i32(self.0, value)
}

///|
let f_buffered_input_stream__marklimit : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/BufferedInputStream", b"marklimit", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#marklimit>
pub fn BufferedInputStream::get_marklimit(self : BufferedInputStream) -> Int32 {
  f_buffered_input_stream__marklimit.get_i32(self.0)
}

///|
pub fn BufferedInputStream::set_marklimit(
  self : BufferedInputStream,
  value : Int32,
) -> Unit {
  f_buffered_input_stream__marklimit.set_i32(self.0, value)
}

///|
let f_buffered_input_stream__markpos : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/BufferedInputStream", b"markpos", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#markpos>
pub fn BufferedInputStream::get_markpos(self : BufferedInputStream) -> Int32 {
  f_buffered_input_stream__markpos.get_i32(self.0)
}

///|
pub fn BufferedInputStream::set_markpos(
  self : BufferedInputStream,
  value : Int32,
) -> Unit {
  f_buffered_input_stream__markpos.set_i32(self.0, value)
}

///|
let f_buffered_input_stream__pos : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/BufferedInputStream", b"pos", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#pos>
pub fn BufferedInputStream::get_pos(self : BufferedInputStream) -> Int32 {
  f_buffered_input_stream__pos.get_i32(self.0)
}

///|
pub fn BufferedInputStream::set_pos(
  self : BufferedInputStream,
  value : Int32,
) -> Unit {
  f_buffered_input_stream__pos.set_i32(self.0, value)
}

///|
let m_buffered_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#available()>
pub fn BufferedInputStream::available(
  self : BufferedInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_buffered_input_stream__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_buffered_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedInputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#close()>
pub fn BufferedInputStream::close(
  self : BufferedInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_buffered_input_stream__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedInputStream", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#mark(int)>
pub fn BufferedInputStream::mark(
  self : BufferedInputStream,
  readlimit : Int32,
) -> Unit {
  m_buffered_input_stream__mark.invoke_void_i32(self.0, readlimit)
}

///|
let m_buffered_input_stream__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedInputStream", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#markSupported()>
pub fn BufferedInputStream::mark_supported(self : BufferedInputStream) -> Bool {
  let value = m_buffered_input_stream__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_buffered_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedInputStream", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#BufferedInputStream(java.io.InputStream)>
pub fn[T : IsInputStream] BufferedInputStream::new(
  in_ : T,
) -> BufferedInputStream {
  let made = m_buffered_input_stream__new.invoke_new_obj(
    in_.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => BufferedInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BufferedInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_buffered_input_stream__new_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedInputStream", b"<init>", b"(Ljava/io/InputStream;I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#BufferedInputStream(java.io.InputStream,%20int)>
pub fn[T : IsInputStream] BufferedInputStream::new_int(
  in_ : T,
  size : Int32,
) -> BufferedInputStream {
  let args = m_buffered_input_stream__new_int.borrow_args(2)
  let held0 = in_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, size)
  let made = m_buffered_input_stream__new_int.invoke_new(args)
  m_buffered_input_stream__new_int.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => BufferedInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      BufferedInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_buffered_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#read()>
pub fn BufferedInputStream::read(
  self : BufferedInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_buffered_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_buffered_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#read(byte[],%20int,%20int)>
pub fn BufferedInputStream::read_array_byte_int_int(
  self : BufferedInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_buffered_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_buffered_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_buffered_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_buffered_input_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedInputStream", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#reset()>
pub fn BufferedInputStream::reset(
  self : BufferedInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_buffered_input_stream__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_buffered_input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/BufferedInputStream", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/BufferedInputStream#skip(long)>
pub fn BufferedInputStream::skip(
  self : BufferedInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_buffered_input_stream__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_buffered_input_stream__skip.invoke_i64(self.0, args)
  m_buffered_input_stream__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] BufferedInputStream::cast(
  obj : T,
) -> BufferedInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#read(byte[])>
pub fn BufferedInputStream::read_array_byte(
  self : BufferedInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_filter_input_stream().read_array_byte(b)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn BufferedInputStream::read_all_bytes(
  self : BufferedInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn BufferedInputStream::read_n_bytes(
  self : BufferedInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn BufferedInputStream::read_n_bytes_array_byte_int_int(
  self : BufferedInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn BufferedInputStream::skip_n_bytes(
  self : BufferedInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] BufferedInputStream::transfer_to(
  self : BufferedInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
