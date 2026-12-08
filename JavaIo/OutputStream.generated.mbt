///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream>
/// java: java.io.OutputStream
pub struct OutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for OutputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for OutputStream with fn from_jobject(obj) {
  OutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for OutputStream with fn static_class_name() {
  Some(b"java/io/OutputStream")
}

///|
pub impl Eq for OutputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for OutputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for OutputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend OutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend OutputStream with Eq::{equal, not_equal}

///|
pub extend OutputStream with Hash::{hash_combine, hash}

///|
pub extend OutputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for OutputStream with fn to_repr(self) {
  @debug.Repr::opaque_("OutputStream", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend OutputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsOutputStream {
  fn as_output_stream(Self) -> OutputStream
}

///|
pub impl IsOutputStream for OutputStream with fn as_output_stream(self) {
  self
}

///|
pub extend OutputStream with IsOutputStream::{as_output_stream}

///|
pub impl IsCloseable for OutputStream with fn as_closeable(self) {
  Closeable::from_jobject(self.0)
}

///|
pub extend OutputStream with IsCloseable::{as_closeable}

///|
pub impl IsFlushable for OutputStream with fn as_flushable(self) {
  Flushable::from_jobject(self.0)
}

///|
pub extend OutputStream with IsFlushable::{as_flushable}

///|
pub impl @JavaLang.IsAutoCloseable for OutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend OutputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for OutputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend OutputStream with @JavaLang.IsObject::{as_object}

///|
let m_output_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#close()>
pub fn OutputStream::close(
  self : OutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_output_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_output_stream__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStream", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#flush()>
pub fn OutputStream::flush(
  self : OutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_output_stream__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStream", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#OutputStream()>
pub fn OutputStream::new() -> OutputStream {
  let made = m_output_stream__new.invoke_new_0()
  match made {
    Some(obj) => OutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      OutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_output_stream__null_output_stream : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStream", b"nullOutputStream", b"()Ljava/io/OutputStream;", true,
)

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#nullOutputStream()>
pub fn OutputStream::null_output_stream() -> OutputStream? raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_output_stream__null_output_stream.invoke_static_obj_0()
  match value {
    None => None
    Some(obj) => Some(OutputStream::from_jobject(obj))
  }
}

///|
pub fn OutputStream::null_output_stream_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_output_stream__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStream", b"write", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#write(byte[])>
pub fn OutputStream::write(
  self : OutputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_output_stream__write.invoke_void_obj(self.0, b.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#write(int)>
pub fn OutputStream::write_int(
  self : OutputStream,
  arg0 : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_output_stream__write_int.invoke_void_i32(self.0, arg0)
  @JniRuntime.check_jni()
}

///|
let m_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"java/io/OutputStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#write(byte[],%20int,%20int)>
pub fn OutputStream::write_int_int(
  self : OutputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] OutputStream::cast(obj : T) -> OutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}
