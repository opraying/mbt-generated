///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberInputStream>
/// java: java.io.LineNumberInputStream
pub struct LineNumberInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LineNumberInputStream with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LineNumberInputStream with fn from_jobject(
  obj,
) {
  LineNumberInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for LineNumberInputStream with fn static_class_name() {
  Some(b"java/io/LineNumberInputStream")
}

///|
pub impl Eq for LineNumberInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LineNumberInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LineNumberInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LineNumberInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LineNumberInputStream with Eq::{equal, not_equal}

///|
pub extend LineNumberInputStream with Hash::{hash_combine, hash}

///|
pub extend LineNumberInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for LineNumberInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "LineNumberInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LineNumberInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsLineNumberInputStream {
  fn as_line_number_input_stream(Self) -> LineNumberInputStream
}

///|
pub impl IsLineNumberInputStream for LineNumberInputStream with fn as_line_number_input_stream(
  self,
) {
  self
}

///|
pub extend LineNumberInputStream with IsLineNumberInputStream::{
  as_line_number_input_stream,
}

///|
pub impl IsCloseable for LineNumberInputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend LineNumberInputStream with IsCloseable::{as_closeable}

///|
pub impl IsFilterInputStream for LineNumberInputStream with fn as_filter_input_stream(
  self,
) {
  FilterInputStream::from_jobject(self.0)
}

///|
pub extend LineNumberInputStream with IsFilterInputStream::{
  as_filter_input_stream,
}

///|
pub impl IsInputStream for LineNumberInputStream with fn as_input_stream(self) {
  InputStream::from_jobject(self.0)
}

///|
pub extend LineNumberInputStream with IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for LineNumberInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend LineNumberInputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for LineNumberInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LineNumberInputStream with @JavaLang.IsObject::{as_object}

///|
let m_line_number_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberInputStream#available()>
pub fn LineNumberInputStream::available(
  self : LineNumberInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_line_number_input_stream__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_line_number_input_stream__line_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberInputStream", b"getLineNumber", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberInputStream#getLineNumber()>
pub fn LineNumberInputStream::line_number(
  self : LineNumberInputStream,
) -> Int32 {
  let value = m_line_number_input_stream__line_number.invoke_i32_0(self.0)
  value
}

///|
let m_line_number_input_stream__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberInputStream", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberInputStream#mark(int)>
pub fn LineNumberInputStream::mark(
  self : LineNumberInputStream,
  readlimit : Int32,
) -> Unit {
  m_line_number_input_stream__mark.invoke_void_i32(self.0, readlimit)
}

///|
let m_line_number_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberInputStream", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberInputStream#LineNumberInputStream(java.io.InputStream)>
pub fn[T : IsInputStream] LineNumberInputStream::new(
  in_ : T,
) -> LineNumberInputStream {
  let made = m_line_number_input_stream__new.invoke_new_obj(
    in_.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => LineNumberInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      LineNumberInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_line_number_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberInputStream#read()>
pub fn LineNumberInputStream::read(
  self : LineNumberInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_line_number_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_line_number_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberInputStream#read(byte[],%20int,%20int)>
pub fn LineNumberInputStream::read_array_byte_int_int(
  self : LineNumberInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_line_number_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_line_number_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_line_number_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_line_number_input_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberInputStream", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberInputStream#reset()>
pub fn LineNumberInputStream::reset(
  self : LineNumberInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_line_number_input_stream__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_line_number_input_stream__set_line_number : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberInputStream", b"setLineNumber", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberInputStream#setLineNumber(int)>
pub fn LineNumberInputStream::set_line_number(
  self : LineNumberInputStream,
  line_number : Int32,
) -> Unit {
  m_line_number_input_stream__set_line_number.invoke_void_i32(
    self.0,
    line_number,
  )
}

///|
let m_line_number_input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/LineNumberInputStream", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/LineNumberInputStream#skip(long)>
pub fn LineNumberInputStream::skip(
  self : LineNumberInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_line_number_input_stream__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_line_number_input_stream__skip.invoke_i64(self.0, args)
  m_line_number_input_stream__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] LineNumberInputStream::cast(
  obj : T,
) -> LineNumberInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#read(byte[])>
pub fn LineNumberInputStream::read_array_byte(
  self : LineNumberInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_filter_input_stream().read_array_byte(b)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#close()>
pub fn LineNumberInputStream::close(
  self : LineNumberInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_filter_input_stream().close()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#markSupported()>
pub fn LineNumberInputStream::mark_supported(
  self : LineNumberInputStream,
) -> Bool {
  self.as_filter_input_stream().mark_supported()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn LineNumberInputStream::read_all_bytes(
  self : LineNumberInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn LineNumberInputStream::read_n_bytes(
  self : LineNumberInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn LineNumberInputStream::read_n_bytes_array_byte_int_int(
  self : LineNumberInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn LineNumberInputStream::skip_n_bytes(
  self : LineNumberInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : IsOutputStream] LineNumberInputStream::transfer_to(
  self : LineNumberInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
