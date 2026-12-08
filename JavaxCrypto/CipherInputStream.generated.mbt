///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherInputStream>
/// java: javax.crypto.CipherInputStream
pub struct CipherInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CipherInputStream with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CipherInputStream with fn from_jobject(obj) {
  CipherInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for CipherInputStream with fn static_class_name() {
  Some(b"javax/crypto/CipherInputStream")
}

///|
pub impl Eq for CipherInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CipherInputStream with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CipherInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CipherInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CipherInputStream with Eq::{equal, not_equal}

///|
pub extend CipherInputStream with Hash::{hash_combine, hash}

///|
pub extend CipherInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for CipherInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CipherInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CipherInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsCipherInputStream {
  fn as_cipher_input_stream(Self) -> CipherInputStream
}

///|
pub impl IsCipherInputStream for CipherInputStream with fn as_cipher_input_stream(
  self,
) {
  self
}

///|
pub extend CipherInputStream with IsCipherInputStream::{as_cipher_input_stream}

///|
pub impl @JavaIo.IsCloseable for CipherInputStream with fn as_closeable(self) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend CipherInputStream with @JavaIo.IsCloseable::{as_closeable}

///|
pub impl @JavaIo.IsFilterInputStream for CipherInputStream with fn as_filter_input_stream(
  self,
) {
  @JavaIo.FilterInputStream::from_jobject(self.0)
}

///|
pub extend CipherInputStream with @JavaIo.IsFilterInputStream::{
  as_filter_input_stream,
}

///|
pub impl @JavaIo.IsInputStream for CipherInputStream with fn as_input_stream(
  self,
) {
  @JavaIo.InputStream::from_jobject(self.0)
}

///|
pub extend CipherInputStream with @JavaIo.IsInputStream::{as_input_stream}

///|
pub impl @JavaLang.IsAutoCloseable for CipherInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend CipherInputStream with @JavaLang.IsAutoCloseable::{as_auto_closeable}

///|
pub impl @JavaLang.IsObject for CipherInputStream with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CipherInputStream with @JavaLang.IsObject::{as_object}

///|
let m_cipher_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherInputStream#available()>
pub fn CipherInputStream::available(
  self : CipherInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_cipher_input_stream__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherInputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherInputStream#close()>
pub fn CipherInputStream::close(
  self : CipherInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_cipher_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_cipher_input_stream__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherInputStream", b"markSupported", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherInputStream#markSupported()>
pub fn CipherInputStream::mark_supported(self : CipherInputStream) -> Bool {
  let value = m_cipher_input_stream__mark_supported.invoke_bool_0(self.0)
  value
}

///|
let m_cipher_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherInputStream", b"<init>", b"(Ljava/io/InputStream;)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherInputStream#CipherInputStream(java.io.InputStream)>
pub fn[T : @JavaIo.IsInputStream] CipherInputStream::new(
  is_ : T,
) -> CipherInputStream {
  let made = m_cipher_input_stream__new.invoke_new_obj(
    is_.as_input_stream().as_jobject(),
  )
  match made {
    Some(obj) => CipherInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CipherInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cipher_input_stream__new_cipher : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherInputStream", b"<init>", b"(Ljava/io/InputStream;Ljavax/crypto/Cipher;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherInputStream#CipherInputStream(java.io.InputStream,%20javax.crypto.Cipher)>
pub fn[T0 : @JavaIo.IsInputStream, T1 : IsCipher] CipherInputStream::new_cipher(
  is_ : T0,
  c : T1,
) -> CipherInputStream {
  let args = m_cipher_input_stream__new_cipher.borrow_args(2)
  let held0 = is_.as_input_stream().as_jobject()
  args.set_obj(0, held0)
  let held1 = c.as_cipher().as_jobject()
  args.set_obj(1, held1)
  let made = m_cipher_input_stream__new_cipher.invoke_new(args)
  m_cipher_input_stream__new_cipher.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => CipherInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      CipherInputStream::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_cipher_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherInputStream#read()>
pub fn CipherInputStream::read(
  self : CipherInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_cipher_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher_input_stream__read_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherInputStream", b"read", b"([B)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherInputStream#read(byte[])>
pub fn CipherInputStream::read_array_byte(
  self : CipherInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_cipher_input_stream__read_array_byte.invoke_i32_obj(
    self.0,
    b.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherInputStream#read(byte[],%20int,%20int)>
pub fn CipherInputStream::read_array_byte_int_int(
  self : CipherInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_cipher_input_stream__read_array_byte_int_int.borrow_args(3)
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_cipher_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_cipher_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_cipher_input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"javax/crypto/CipherInputStream", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/javax/crypto/CipherInputStream#skip(long)>
pub fn CipherInputStream::skip(
  self : CipherInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_cipher_input_stream__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_cipher_input_stream__skip.invoke_i64(self.0, args)
  m_cipher_input_stream__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] CipherInputStream::cast(
  obj : T,
) -> CipherInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#mark(int)>
pub fn CipherInputStream::mark(
  self : CipherInputStream,
  readlimit : Int32,
) -> Unit {
  self.as_filter_input_stream().mark(readlimit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FilterInputStream#reset()>
pub fn CipherInputStream::reset(
  self : CipherInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_filter_input_stream().reset()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn CipherInputStream::read_all_bytes(
  self : CipherInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn CipherInputStream::read_n_bytes(
  self : CipherInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn CipherInputStream::read_n_bytes_array_byte_int_int(
  self : CipherInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn CipherInputStream::skip_n_bytes(
  self : CipherInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : @JavaIo.IsOutputStream] CipherInputStream::transfer_to(
  self : CipherInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
