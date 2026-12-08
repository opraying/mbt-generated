///|
/// Docs: <https://developer.android.com/reference/java/io/StringBufferInputStream>
/// java: java.io.StringBufferInputStream
pub struct StringBufferInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StringBufferInputStream with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StringBufferInputStream with fn from_jobject(
  obj,
) {
  StringBufferInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for StringBufferInputStream with fn static_class_name() {
  Some(b"java/io/StringBufferInputStream")
}

///|
pub impl Eq for StringBufferInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StringBufferInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StringBufferInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StringBufferInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StringBufferInputStream with Eq::{equal, not_equal}

///|
pub extend StringBufferInputStream with Hash::{hash_combine, hash}

///|
pub extend StringBufferInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for StringBufferInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StringBufferInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StringBufferInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsStringBufferInputStream {
  fn as_string_buffer_input_stream(Self) -> StringBufferInputStream
}

///|
pub impl IsStringBufferInputStream for StringBufferInputStream with fn as_string_buffer_input_stream(
  self,
) {
  self
}

///|
pub extend StringBufferInputStream with IsStringBufferInputStream::{
  as_string_buffer_input_stream,
}

///|
pub impl IsCloseable for StringBufferInputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend StringBufferInputStream with IsCloseable::{as_closeable}

///|
pub impl IsInputStream for StringBufferInputStream with fn as_input_stream(self) {
  InputStream::from_jobject(self.0)
}

///|
pub extend StringBufferInputStream with IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for StringBufferInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend StringBufferInputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for StringBufferInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StringBufferInputStream with @JavaLang.IsObject::{as_object}

///|
let f_string_buffer_input_stream__buffer : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/StringBufferInputStream", b"buffer", b"Ljava/lang/String;", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringBufferInputStream#buffer>
pub fn StringBufferInputStream::get_buffer(
  self : StringBufferInputStream,
) -> String? {
  match f_string_buffer_input_stream__buffer.get_obj(self.0) {
    None => None
    Some(obj) => Some(obj.as_string())
  }
}

///|
pub fn StringBufferInputStream::set_buffer(
  self : StringBufferInputStream,
  value : String,
) -> Unit {
  let held = match @JniRuntime.jstring(value) {
    None => @JniRuntime.null_object()
    Some(obj) => obj
  }
  f_string_buffer_input_stream__buffer.set_obj(self.0, Some(held))
  @JniRuntime.keepalive(held)
}

///|
let f_string_buffer_input_stream__count : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/StringBufferInputStream", b"count", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringBufferInputStream#count>
pub fn StringBufferInputStream::get_count(
  self : StringBufferInputStream,
) -> Int32 {
  f_string_buffer_input_stream__count.get_i32(self.0)
}

///|
pub fn StringBufferInputStream::set_count(
  self : StringBufferInputStream,
  value : Int32,
) -> Unit {
  f_string_buffer_input_stream__count.set_i32(self.0, value)
}

///|
let f_string_buffer_input_stream__pos : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"java/io/StringBufferInputStream", b"pos", b"I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringBufferInputStream#pos>
pub fn StringBufferInputStream::get_pos(
  self : StringBufferInputStream,
) -> Int32 {
  f_string_buffer_input_stream__pos.get_i32(self.0)
}

///|
pub fn StringBufferInputStream::set_pos(
  self : StringBufferInputStream,
  value : Int32,
) -> Unit {
  f_string_buffer_input_stream__pos.set_i32(self.0, value)
}

///|
let m_string_buffer_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringBufferInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringBufferInputStream#available()>
pub fn StringBufferInputStream::available(
  self : StringBufferInputStream,
) -> Int32 {
  let value = m_string_buffer_input_stream__available.invoke_i32_0(self.0)
  value
}

///|
let m_string_buffer_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringBufferInputStream", b"<init>", b"(Ljava/lang/String;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringBufferInputStream#StringBufferInputStream(java.lang.String)>
pub fn StringBufferInputStream::new(s : String) -> StringBufferInputStream {
  let args = m_string_buffer_input_stream__new.borrow_args(1)
  args.set_string(0, s)
  let made = m_string_buffer_input_stream__new.invoke_new(args)
  args.drop_locals()
  m_string_buffer_input_stream__new.release_args()
  match made {
    Some(obj) => StringBufferInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      StringBufferInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_string_buffer_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringBufferInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringBufferInputStream#read()>
pub fn StringBufferInputStream::read(self : StringBufferInputStream) -> Int32 {
  let value = m_string_buffer_input_stream__read.invoke_i32_0(self.0)
  value
}

///|
let m_string_buffer_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringBufferInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringBufferInputStream#read(byte[],%20int,%20int)>
pub fn StringBufferInputStream::read_array_byte_int_int(
  self : StringBufferInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 {
  let args = m_string_buffer_input_stream__read_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_string_buffer_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_string_buffer_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_string_buffer_input_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringBufferInputStream", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringBufferInputStream#reset()>
pub fn StringBufferInputStream::reset(self : StringBufferInputStream) -> Unit {
  m_string_buffer_input_stream__reset.invoke_void_0(self.0)
}

///|
let m_string_buffer_input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/StringBufferInputStream", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/StringBufferInputStream#skip(long)>
pub fn StringBufferInputStream::skip(
  self : StringBufferInputStream,
  n : Int64,
) -> Int64 {
  let args = m_string_buffer_input_stream__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_string_buffer_input_stream__skip.invoke_i64(self.0, args)
  m_string_buffer_input_stream__skip.release_args()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StringBufferInputStream::cast(
  obj : T,
) -> StringBufferInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#read(byte[])>
pub fn StringBufferInputStream::read_array_byte(
  self : StringBufferInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_array_byte(b)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn StringBufferInputStream::read_all_bytes(
  self : StringBufferInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn StringBufferInputStream::read_n_bytes(
  self : StringBufferInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn StringBufferInputStream::read_n_bytes_array_byte_int_int(
  self : StringBufferInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn StringBufferInputStream::skip_n_bytes(
  self : StringBufferInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#close()>
pub fn StringBufferInputStream::close(
  self : StringBufferInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().close()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#mark(int)>
pub fn StringBufferInputStream::mark(
  self : StringBufferInputStream,
  readlimit : Int32,
) -> Unit {
  self.as_input_stream().mark(readlimit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#markSupported()>
pub fn StringBufferInputStream::mark_supported(
  self : StringBufferInputStream,
) -> Bool {
  self.as_input_stream().mark_supported()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] StringBufferInputStream::transfer_to(
  self : StringBufferInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
