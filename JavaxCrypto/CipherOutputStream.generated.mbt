///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherOutputStream>
/// java: javax.crypto.CipherOutputStream
pub struct CipherOutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CipherOutputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CipherOutputStream with fn from_jobject(obj) {
  CipherOutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for CipherOutputStream with fn static_class_name() {
  Some(b"javax/crypto/CipherOutputStream")
}

///|
pub impl Eq for CipherOutputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CipherOutputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CipherOutputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CipherOutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CipherOutputStream with Eq::{equal, not_equal}

///|
pub extend CipherOutputStream with Hash::{hash_combine, hash}

///|
pub extend CipherOutputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for CipherOutputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CipherOutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CipherOutputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsCipherOutputStream {
  fn as_cipher_output_stream(Self) -> CipherOutputStream
}

///|
pub impl IsCipherOutputStream for CipherOutputStream with fn as_cipher_output_stream(
  self,
) {
  self
}

///|
pub extend CipherOutputStream with IsCipherOutputStream::{
  as_cipher_output_stream,
}

///|
pub impl @JavaIo.IsCloseable for CipherOutputStream with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend CipherOutputStream with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaIo.IsFilterOutputStream for CipherOutputStream with fn as_filter_output_stream(
  self,
) {
  @JavaIo.FilterOutputStream::from_jobject(self.0)
}

///|
pub extend CipherOutputStream with @JavaIo.IsFilterOutputStream::{
  as_filter_output_stream,
}

///|
pub impl @JavaIo.IsFlushable for CipherOutputStream with fn as_flushable(self) {
  @JavaIo.Flushable::from_jobject(self.0)
}

///|
pub extend CipherOutputStream with @JavaIo.IsFlushable::{as_flushable}

///|
pub impl @JavaIo.IsOutputStream for CipherOutputStream with fn as_output_stream(
  self,
) {
  @JavaIo.OutputStream::from_jobject(self.0)
}

///|
pub extend CipherOutputStream with @JavaIo.IsOutputStream::{as_output_stream}

///|
pub impl @JavaLang.IsAutoCloseable for CipherOutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CipherOutputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for CipherOutputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CipherOutputStream with @JavaLang.IsObject::{as_object}

///|
let m_cipher_output_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherOutputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherOutputStream#close()>
pub fn CipherOutputStream::close(
  self : CipherOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_cipher_output_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_cipher_output_stream__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherOutputStream", b"flush", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherOutputStream#flush()>
pub fn CipherOutputStream::flush(
  self : CipherOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_cipher_output_stream__flush.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_cipher_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherOutputStream", b"<init>", b"(Ljava/io/OutputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherOutputStream#CipherOutputStream(java.io.OutputStream)>
pub fn[T : @JavaIo.IsOutputStream] CipherOutputStream::new(
  os : T,
) -> CipherOutputStream {
  let made = m_cipher_output_stream__new.invoke_new_obj(
    os.as_output_stream().as_jobject(),
  )
  match made {
    Some(obj) => CipherOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CipherOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cipher_output_stream__new_cipher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherOutputStream", b"<init>", b"(Ljava/io/OutputStream;Ljavax/crypto/Cipher;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherOutputStream#CipherOutputStream(java.io.OutputStream,%20javax.crypto.Cipher)>
pub fn[T0 : @JavaIo.IsOutputStream, T1 : IsCipher] CipherOutputStream::new_cipher(
  os : T0,
  c : T1,
) -> CipherOutputStream {
  let args = m_cipher_output_stream__new_cipher.borrow_args(2)
  let held0 = os.as_output_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_cipher().as_jobject()
  args.set_obj(1, held1)
  let made = m_cipher_output_stream__new_cipher.invoke_new(args)
  m_cipher_output_stream__new_cipher.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CipherOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CipherOutputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cipher_output_stream__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherOutputStream", b"write", b"([B)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherOutputStream#write(byte[])>
pub fn CipherOutputStream::write(
  self : CipherOutputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_cipher_output_stream__write.invoke_void_obj(self.0, b.as_jobject())
  @JniRuntime.check_jni()
}

///|
let m_cipher_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherOutputStream", b"write", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherOutputStream#write(int)>
pub fn CipherOutputStream::write_int(
  self : CipherOutputStream,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_cipher_output_stream__write_int.invoke_void_i32(self.0, b)
  @JniRuntime.check_jni()
}

///|
let m_cipher_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherOutputStream", b"write", b"([BII)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherOutputStream#write(byte[],%20int,%20int)>
pub fn CipherOutputStream::write_int_int(
  self : CipherOutputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_cipher_output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    b.as_jobject(),
    off,
    len,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] CipherOutputStream::cast(
  obj : T,
) -> CipherOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}
