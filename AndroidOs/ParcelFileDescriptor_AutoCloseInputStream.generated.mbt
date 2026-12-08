///|
/// An InputStream you can create on a ParcelFileDescriptor, which will take care of calling `ParcelFileDescriptor#close` ParcelFileDescriptor.close()} for you when the stream is closed.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.AutoCloseInputStream>
/// java: android.os.ParcelFileDescriptor$AutoCloseInputStream
pub struct ParcelFileDescriptor_AutoCloseInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_AutoCloseInputStream with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_AutoCloseInputStream with fn from_jobject(
  obj,
) {
  ParcelFileDescriptor_AutoCloseInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_AutoCloseInputStream with fn static_class_name() {
  Some(b"android/os/ParcelFileDescriptor$AutoCloseInputStream")
}

///|
pub impl Eq for ParcelFileDescriptor_AutoCloseInputStream with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelFileDescriptor_AutoCloseInputStream with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelFileDescriptor_AutoCloseInputStream with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with Eq::{equal, not_equal}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ParcelFileDescriptor_AutoCloseInputStream with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ParcelFileDescriptor_AutoCloseInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsParcelFileDescriptor_AutoCloseInputStream {
  fn as_parcel_file_descriptor_auto_close_input_stream(Self) -> ParcelFileDescriptor_AutoCloseInputStream
}

///|
pub impl IsParcelFileDescriptor_AutoCloseInputStream for ParcelFileDescriptor_AutoCloseInputStream with fn as_parcel_file_descriptor_auto_close_input_stream(
  self,
) {
  self
}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with IsParcelFileDescriptor_AutoCloseInputStream::{
  as_parcel_file_descriptor_auto_close_input_stream,
}

///|
pub impl @JavaIo.IsCloseable for ParcelFileDescriptor_AutoCloseInputStream with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with @JavaIo.IsCloseable::{
  as_closeable,
}

///|
pub impl @JavaIo.IsFileInputStream for ParcelFileDescriptor_AutoCloseInputStream with fn as_file_input_stream(
  self,
) {
  @JavaIo.FileInputStream::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with @JavaIo.IsFileInputStream::{
  as_file_input_stream,
}

///|
pub impl @JavaIo.IsInputStream for ParcelFileDescriptor_AutoCloseInputStream with fn as_input_stream(
  self,
) {
  @JavaIo.InputStream::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with @JavaIo.IsInputStream::{
  as_input_stream,
}

///|
pub impl @JavaLang.IsAutoCloseable for ParcelFileDescriptor_AutoCloseInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for ParcelFileDescriptor_AutoCloseInputStream with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseInputStream with @JavaLang.IsObject::{
  as_object,
}

///|
let m_parcel_file_descriptor_auto_close_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor$AutoCloseInputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.AutoCloseInputStream#close()>
pub fn ParcelFileDescriptor_AutoCloseInputStream::close(
  self : ParcelFileDescriptor_AutoCloseInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_parcel_file_descriptor_auto_close_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_parcel_file_descriptor_auto_close_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor$AutoCloseInputStream", b"<init>", b"(Landroid/os/ParcelFileDescriptor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.AutoCloseInputStream#AutoCloseInputStream(android.os.ParcelFileDescriptor)>
pub fn[T : IsParcelFileDescriptor] ParcelFileDescriptor_AutoCloseInputStream::new(
  pfd : T,
) -> ParcelFileDescriptor_AutoCloseInputStream {
  let made = m_parcel_file_descriptor_auto_close_input_stream__new.invoke_new_obj(
    pfd.as_parcel_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => ParcelFileDescriptor_AutoCloseInputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ParcelFileDescriptor_AutoCloseInputStream::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
let m_parcel_file_descriptor_auto_close_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor$AutoCloseInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.AutoCloseInputStream#read()>
pub fn ParcelFileDescriptor_AutoCloseInputStream::read(
  self : ParcelFileDescriptor_AutoCloseInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_parcel_file_descriptor_auto_close_input_stream__read.invoke_i32_0(
    self.0,
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_parcel_file_descriptor_auto_close_input_stream__read_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor$AutoCloseInputStream", b"read", b"([B)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.AutoCloseInputStream#read(byte[])>
pub fn ParcelFileDescriptor_AutoCloseInputStream::read_array_byte(
  self : ParcelFileDescriptor_AutoCloseInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_parcel_file_descriptor_auto_close_input_stream__read_array_byte.invoke_i32_obj(
    self.0,
    b.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_parcel_file_descriptor_auto_close_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor$AutoCloseInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.AutoCloseInputStream#read(byte[],%20int,%20int)>
pub fn ParcelFileDescriptor_AutoCloseInputStream::read_array_byte_int_int(
  self : ParcelFileDescriptor_AutoCloseInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_parcel_file_descriptor_auto_close_input_stream__read_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_parcel_file_descriptor_auto_close_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_parcel_file_descriptor_auto_close_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelFileDescriptor_AutoCloseInputStream::cast(
  obj : T,
) -> ParcelFileDescriptor_AutoCloseInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#skip(long)>
pub fn ParcelFileDescriptor_AutoCloseInputStream::skip(
  self : ParcelFileDescriptor_AutoCloseInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  self.as_file_input_stream().skip(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#available()>
pub fn ParcelFileDescriptor_AutoCloseInputStream::available(
  self : ParcelFileDescriptor_AutoCloseInputStream,
) -> Int32 raise @JniRuntime.JniError {
  self.as_file_input_stream().available()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#getFD()>
pub fn ParcelFileDescriptor_AutoCloseInputStream::fd(
  self : ParcelFileDescriptor_AutoCloseInputStream,
) -> @JavaIo.FileDescriptor? raise @JniRuntime.JniError {
  self.as_file_input_stream().fd()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#getChannel()>
pub fn ParcelFileDescriptor_AutoCloseInputStream::channel(
  self : ParcelFileDescriptor_AutoCloseInputStream,
) -> @JavaNioChannels.FileChannel? {
  self.as_file_input_stream().channel()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#finalize()>
pub fn ParcelFileDescriptor_AutoCloseInputStream::finalize(
  self : ParcelFileDescriptor_AutoCloseInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_file_input_stream().finalize()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn ParcelFileDescriptor_AutoCloseInputStream::read_all_bytes(
  self : ParcelFileDescriptor_AutoCloseInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn ParcelFileDescriptor_AutoCloseInputStream::read_n_bytes(
  self : ParcelFileDescriptor_AutoCloseInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn ParcelFileDescriptor_AutoCloseInputStream::read_n_bytes_array_byte_int_int(
  self : ParcelFileDescriptor_AutoCloseInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn ParcelFileDescriptor_AutoCloseInputStream::skip_n_bytes(
  self : ParcelFileDescriptor_AutoCloseInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#mark(int)>
pub fn ParcelFileDescriptor_AutoCloseInputStream::mark(
  self : ParcelFileDescriptor_AutoCloseInputStream,
  readlimit : Int32,
) -> Unit {
  self.as_input_stream().mark(readlimit)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#reset()>
pub fn ParcelFileDescriptor_AutoCloseInputStream::reset(
  self : ParcelFileDescriptor_AutoCloseInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().reset()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/InputStream#markSupported()>
pub fn ParcelFileDescriptor_AutoCloseInputStream::mark_supported(
  self : ParcelFileDescriptor_AutoCloseInputStream,
) -> Bool {
  self.as_input_stream().mark_supported()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : @JavaIo.IsOutputStream] ParcelFileDescriptor_AutoCloseInputStream::transfer_to(
  self : ParcelFileDescriptor_AutoCloseInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
