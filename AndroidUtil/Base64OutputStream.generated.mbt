///|
/// An OutputStream that does Base64 encoding on the data written to it, writing the resulting data to another OutputStream.
/// Docs: <https://developer.android.com/reference/android/util/Base64OutputStream>
/// java: android.util.Base64OutputStream
pub struct Base64OutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Base64OutputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Base64OutputStream with fn from_jobject(obj) {
  Base64OutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for Base64OutputStream with fn static_class_name() {
  Some(b"android/util/Base64OutputStream")
}

///|
pub impl Eq for Base64OutputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Base64OutputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Base64OutputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Base64OutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Base64OutputStream with Eq::{equal, not_equal}

///|
pub extend Base64OutputStream with Hash::{hash_combine, hash}

///|
pub extend Base64OutputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for Base64OutputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "Base64OutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend Base64OutputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsBase64OutputStream {
  fn as_base64output_stream(Self) -> Base64OutputStream
}

///|
pub impl IsBase64OutputStream for Base64OutputStream with fn as_base64output_stream(
  self,
) {
  self
}

///|
pub extend Base64OutputStream with IsBase64OutputStream::{
  as_base64output_stream,
}

///|
pub impl @JavaIo.IsCloseable for Base64OutputStream with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend Base64OutputStream with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaIo.IsFilterOutputStream for Base64OutputStream with fn as_filter_output_stream(
  self,
) {
  @JavaIo.FilterOutputStream::from_jobject(self.0)
}

///|
pub extend Base64OutputStream with @JavaIo.IsFilterOutputStream::{
  as_filter_output_stream,
}

///|
pub impl @JavaIo.IsFlushable for Base64OutputStream with fn as_flushable(self) {
  @JavaIo.Flushable::from_jobject(self.0)
}

///|
pub extend Base64OutputStream with @JavaIo.IsFlushable::{as_flushable}

///|
pub impl @JavaIo.IsOutputStream for Base64OutputStream with fn as_output_stream(
  self,
) {
  @JavaIo.OutputStream::from_jobject(self.0)
}

///|
pub extend Base64OutputStream with @JavaIo.IsOutputStream::{as_output_stream}

///|
pub impl @JavaLang.IsAutoCloseable for Base64OutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend Base64OutputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for Base64OutputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Base64OutputStream with @JavaLang.IsObject::{as_object}

///|
let m_base64output_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64OutputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64OutputStream#close()>
pub fn Base64OutputStream::close(
  self : Base64OutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_base64output_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_base64output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64OutputStream", b"<init>", b"(Ljava/io/OutputStream;I)V", false,
)

///|
/// Performs Base64 encoding on the data written to the stream, writing the encoded data to another OutputStream.
/// Docs: <https://developer.android.com/reference/android/util/Base64OutputStream#Base64OutputStream(java.io.OutputStream,%20int)>
pub fn[T : @JavaIo.IsOutputStream] Base64OutputStream::new(
  out : T,
  flags : Int32,
) -> Base64OutputStream {
  let args = m_base64output_stream__new.borrow_args(2)
  let held0 = out.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, flags)
  let made = m_base64output_stream__new.invoke_new(args)
  m_base64output_stream__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => Base64OutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Base64OutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_base64output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64OutputStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64OutputStream#write(int)>
pub fn Base64OutputStream::write_int(
  self : Base64OutputStream,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_base64output_stream__write_int.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

///|
let m_base64output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/util/Base64OutputStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/util/Base64OutputStream#write(byte[],%20int,%20int)>
pub fn Base64OutputStream::write_int_int(
  self : Base64OutputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_base64output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] Base64OutputStream::cast(
  obj : T,
) -> Base64OutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#write(byte[])>
pub fn Base64OutputStream::write(
  self : Base64OutputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_filter_output_stream().write(b)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterOutputStream#flush()>
pub fn Base64OutputStream::flush(
  self : Base64OutputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_filter_output_stream().flush()
}
