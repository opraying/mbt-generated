///|
/// An InputStream that does Base64 decoding on the data read through it.
/// Docs: <https://developer.android.com/reference/android/util/Base64InputStream>
/// java: android.util.Base64InputStream
pub struct Base64InputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Base64InputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Base64InputStream with fn from_jobject(obj) {
  Base64InputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for Base64InputStream with fn static_class_name() {
  Some(b"android/util/Base64InputStream")
}

///|
pub impl Eq for Base64InputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Base64InputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Base64InputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Base64InputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Base64InputStream with Eq::{equal, not_equal}

///|
pub extend Base64InputStream with Hash::{hash_combine, hash}

///|
pub extend Base64InputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for Base64InputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Base64InputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Base64InputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsBase64InputStream {
  fn as_base64input_stream(Self) -> Base64InputStream
}

///|
pub impl IsBase64InputStream for Base64InputStream with fn as_base64input_stream(
  self,
) {
  self
}

///|
pub extend Base64InputStream with IsBase64InputStream::{as_base64input_stream}

///|
pub impl @JavaIo.IsCloseable for Base64InputStream with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend Base64InputStream with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaIo.IsFilterInputStream for Base64InputStream with fn as_filter_input_stream(
  self,
) {
  @JavaIo.FilterInputStream::from_jobject(self.0)
}

///|
pub extend Base64InputStream with @JavaIo.IsFilterInputStream::{
  as_filter_input_stream,
}

///|
pub impl @JavaIo.IsInputStream for Base64InputStream with fn as_input_stream(
  self,
) {
  @JavaIo.InputStream::from_jobject(self.0)
}

///|
pub extend Base64InputStream with @JavaIo.IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for Base64InputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Base64InputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for Base64InputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Base64InputStream with @JavaLang.IsObject::{as_object}

///|
let m_base64input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64InputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64InputStream#available()>
pub fn Base64InputStream::available(self : Base64InputStream) -> Int32 {
  let value = m_base64input_stream__available.invoke_i32_0(self.0)
  value
}

///|
let m_base64input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64InputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64InputStream#close()>
pub fn Base64InputStream::close(
  self : Base64InputStream,
) -> Unit raise @JniRuntime.JniError {
  m_base64input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_base64input_stream__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64InputStream", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64InputStream#mark(int)>
pub fn Base64InputStream::mark(
  self : Base64InputStream,
  readlimit : Int32,
) -> Unit {
  m_base64input_stream__mark.invoke_void_i32(self.0, readlimit)
}

///|
let m_base64input_stream__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64InputStream", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64InputStream#markSupported()>
pub fn Base64InputStream::mark_supported(self : Base64InputStream) -> Bool {
  let value = m_base64input_stream__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_base64input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64InputStream", b"<init>", b"(Ljava/io/InputStream;I)V", false,
)

///|
/// An InputStream that performs Base64 decoding on the data read from the wrapped stream.
/// Docs: <https://developer.android.com/reference/android/util/Base64InputStream#Base64InputStream(java.io.InputStream,%20int)>
pub fn[T : @JavaIo.IsInputStream] Base64InputStream::new(
  in_ : T,
  flags : Int32,
) -> Base64InputStream {
  let args = m_base64input_stream__new.borrow_args(2)
  let held0 = in_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let made = m_base64input_stream__new.invoke_new(args)
  m_base64input_stream__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Base64InputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Base64InputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_base64input_stream__read_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64InputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64InputStream#read(byte[],%20int,%20int)>
pub fn Base64InputStream::read_int_int(
  self : Base64InputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_base64input_stream__read_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_base64input_stream__read_int_int.invoke_i32(self.0, args)
  m_base64input_stream__read_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_base64input_stream__read_noargs : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64InputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64InputStream#read()>
pub fn Base64InputStream::read_noargs(
  self : Base64InputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_base64input_stream__read_noargs.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_base64input_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64InputStream", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64InputStream#reset()>
pub fn Base64InputStream::reset(self : Base64InputStream) -> Unit {
  m_base64input_stream__reset.invoke_void_0(self.0)
}

///|
let m_base64input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64InputStream", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64InputStream#skip(long)>
pub fn Base64InputStream::skip(
  self : Base64InputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_base64input_stream__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_base64input_stream__skip.invoke_i64(self.0, args)
  m_base64input_stream__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] Base64InputStream::cast(
  obj : T,
) -> Base64InputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#read(byte[])>
pub fn Base64InputStream::read_array_byte(
  self : Base64InputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  self.as_filter_input_stream().read_array_byte(b)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn Base64InputStream::read_all_bytes(
  self : Base64InputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn Base64InputStream::read_n_bytes(
  self : Base64InputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn Base64InputStream::read_n_bytes_array_byte_int_int(
  self : Base64InputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn Base64InputStream::skip_n_bytes(
  self : Base64InputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : @JavaIo.IsOutputStream] Base64InputStream::transfer_to(
  self : Base64InputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
