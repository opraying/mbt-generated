///|
/// An OutputStream you can create on a ParcelFileDescriptor, which will take care of calling `ParcelFileDescriptor#close` ParcelFileDescriptor.close()} for you when the stream is closed.
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.AutoCloseOutputStream>
/// java: android.os.ParcelFileDescriptor$AutoCloseOutputStream
pub struct ParcelFileDescriptor_AutoCloseOutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_AutoCloseOutputStream with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_AutoCloseOutputStream with fn from_jobject(
  obj,
) {
  ParcelFileDescriptor_AutoCloseOutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for ParcelFileDescriptor_AutoCloseOutputStream with fn static_class_name() {
  Some(b"android/os/ParcelFileDescriptor$AutoCloseOutputStream")
}

///|
pub impl Eq for ParcelFileDescriptor_AutoCloseOutputStream with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for ParcelFileDescriptor_AutoCloseOutputStream with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ParcelFileDescriptor_AutoCloseOutputStream with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with Eq::{
  equal,
  not_equal,
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with Hash::{
  hash_combine,
  hash,
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for ParcelFileDescriptor_AutoCloseOutputStream with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "ParcelFileDescriptor_AutoCloseOutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsParcelFileDescriptor_AutoCloseOutputStream {
  fn as_parcel_file_descriptor_auto_close_output_stream(Self) -> ParcelFileDescriptor_AutoCloseOutputStream
}

///|
pub impl IsParcelFileDescriptor_AutoCloseOutputStream for ParcelFileDescriptor_AutoCloseOutputStream with fn as_parcel_file_descriptor_auto_close_output_stream(
  self,
) {
  self
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with IsParcelFileDescriptor_AutoCloseOutputStream::{
  as_parcel_file_descriptor_auto_close_output_stream,
}

///|
pub impl @JavaIo.IsCloseable for ParcelFileDescriptor_AutoCloseOutputStream with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with @JavaIo.IsCloseable::{
  as_closeable,
}

///|
pub impl @JavaIo.IsFileOutputStream for ParcelFileDescriptor_AutoCloseOutputStream with fn as_file_output_stream(
  self,
) {
  @JavaIo.FileOutputStream::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with @JavaIo.IsFileOutputStream::{
  as_file_output_stream,
}

///|
pub impl @JavaIo.IsFlushable for ParcelFileDescriptor_AutoCloseOutputStream with fn as_flushable(
  self,
) {
  @JavaIo.Flushable::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with @JavaIo.IsFlushable::{
  as_flushable,
}

///|
pub impl @JavaIo.IsOutputStream for ParcelFileDescriptor_AutoCloseOutputStream with fn as_output_stream(
  self,
) {
  @JavaIo.OutputStream::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with @JavaIo.IsOutputStream::{
  as_output_stream,
}

///|
pub impl @JavaLang.IsAutoCloseable for ParcelFileDescriptor_AutoCloseOutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for ParcelFileDescriptor_AutoCloseOutputStream with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ParcelFileDescriptor_AutoCloseOutputStream with @JavaLang.IsObject::{
  as_object,
}

///|
let m_parcel_file_descriptor_auto_close_output_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor$AutoCloseOutputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.AutoCloseOutputStream#close()>
pub fn ParcelFileDescriptor_AutoCloseOutputStream::close(
  self : ParcelFileDescriptor_AutoCloseOutputStream,
) -> Unit raise @JniRuntime.JniError {
  m_parcel_file_descriptor_auto_close_output_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_parcel_file_descriptor_auto_close_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/os/ParcelFileDescriptor$AutoCloseOutputStream", b"<init>", b"(Landroid/os/ParcelFileDescriptor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.AutoCloseOutputStream#AutoCloseOutputStream(android.os.ParcelFileDescriptor)>
pub fn[T : IsParcelFileDescriptor] ParcelFileDescriptor_AutoCloseOutputStream::new(
  pfd : T,
) -> ParcelFileDescriptor_AutoCloseOutputStream {
  let made = m_parcel_file_descriptor_auto_close_output_stream__new.invoke_new_obj(
    pfd.as_parcel_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => ParcelFileDescriptor_AutoCloseOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      ParcelFileDescriptor_AutoCloseOutputStream::from_jobject(
        @JniRuntime.null_object(),
      )
    }
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ParcelFileDescriptor_AutoCloseOutputStream::cast(
  obj : T,
) -> ParcelFileDescriptor_AutoCloseOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#write(int)>
pub fn ParcelFileDescriptor_AutoCloseOutputStream::write_int(
  self : ParcelFileDescriptor_AutoCloseOutputStream,
  b : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_file_output_stream().write_int(b)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#write(byte[])>
pub fn ParcelFileDescriptor_AutoCloseOutputStream::write(
  self : ParcelFileDescriptor_AutoCloseOutputStream,
  b : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  self.as_file_output_stream().write(b)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#write(byte[],%20int,%20int)>
pub fn ParcelFileDescriptor_AutoCloseOutputStream::write_int_int(
  self : ParcelFileDescriptor_AutoCloseOutputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Unit raise @JniRuntime.JniError {
  self.as_file_output_stream().write_int_int(b, off, len)
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#getFD()>
pub fn ParcelFileDescriptor_AutoCloseOutputStream::fd(
  self : ParcelFileDescriptor_AutoCloseOutputStream,
) -> @JavaIo.FileDescriptor? raise @JniRuntime.JniError {
  self.as_file_output_stream().fd()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#getChannel()>
pub fn ParcelFileDescriptor_AutoCloseOutputStream::channel(
  self : ParcelFileDescriptor_AutoCloseOutputStream,
) -> @JavaNioChannels.FileChannel? {
  self.as_file_output_stream().channel()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#finalize()>
pub fn ParcelFileDescriptor_AutoCloseOutputStream::finalize(
  self : ParcelFileDescriptor_AutoCloseOutputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_file_output_stream().finalize()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#flush()>
pub fn ParcelFileDescriptor_AutoCloseOutputStream::flush(
  self : ParcelFileDescriptor_AutoCloseOutputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream().flush()
}
