///|
/// An OutputStream you can create on a ParcelFileDescriptor, which will take care of calling `ParcelFileDescriptor#close` ParcelFileDescriptor.close()} for you when the stream is closed.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseOutputStream>
/// java: android.content.res.AssetFileDescriptor$AutoCloseOutputStream
pub struct AssetFileDescriptor_AutoCloseOutputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AssetFileDescriptor_AutoCloseOutputStream with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AssetFileDescriptor_AutoCloseOutputStream with fn from_jobject(
  obj,
) {
  AssetFileDescriptor_AutoCloseOutputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for AssetFileDescriptor_AutoCloseOutputStream with fn static_class_name() {
  Some(b"android/content/res/AssetFileDescriptor$AutoCloseOutputStream")
}

///|
pub impl Eq for AssetFileDescriptor_AutoCloseOutputStream with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AssetFileDescriptor_AutoCloseOutputStream with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AssetFileDescriptor_AutoCloseOutputStream with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with Eq::{equal, not_equal}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AssetFileDescriptor_AutoCloseOutputStream with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AssetFileDescriptor_AutoCloseOutputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with @debug.Debug::{
  to_repr,
}

///|
pub(open) trait IsAssetFileDescriptor_AutoCloseOutputStream {
  fn as_asset_file_descriptor_auto_close_output_stream(Self) -> AssetFileDescriptor_AutoCloseOutputStream
}

///|
pub impl IsAssetFileDescriptor_AutoCloseOutputStream for AssetFileDescriptor_AutoCloseOutputStream with fn as_asset_file_descriptor_auto_close_output_stream(
  self,
) {
  self
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with IsAssetFileDescriptor_AutoCloseOutputStream::{
  as_asset_file_descriptor_auto_close_output_stream,
}

///|
pub impl @AndroidOs.IsParcelFileDescriptor_AutoCloseOutputStream for AssetFileDescriptor_AutoCloseOutputStream with fn as_parcel_file_descriptor_auto_close_output_stream(
  self,
) {
  @AndroidOs.ParcelFileDescriptor_AutoCloseOutputStream::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with @AndroidOs.IsParcelFileDescriptor_AutoCloseOutputStream::{
  as_parcel_file_descriptor_auto_close_output_stream,
}

///|
pub impl @JavaIo.IsCloseable for AssetFileDescriptor_AutoCloseOutputStream with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with @JavaIo.IsCloseable::{
  as_closeable,
}

///|
pub impl @JavaIo.IsFileOutputStream for AssetFileDescriptor_AutoCloseOutputStream with fn as_file_output_stream(
  self,
) {
  @JavaIo.FileOutputStream::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with @JavaIo.IsFileOutputStream::{
  as_file_output_stream,
}

///|
pub impl @JavaIo.IsFlushable for AssetFileDescriptor_AutoCloseOutputStream with fn as_flushable(
  self,
) {
  @JavaIo.Flushable::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with @JavaIo.IsFlushable::{
  as_flushable,
}

///|
pub impl @JavaIo.IsOutputStream for AssetFileDescriptor_AutoCloseOutputStream with fn as_output_stream(
  self,
) {
  @JavaIo.OutputStream::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with @JavaIo.IsOutputStream::{
  as_output_stream,
}

///|
pub impl @JavaLang.IsAutoCloseable for AssetFileDescriptor_AutoCloseOutputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for AssetFileDescriptor_AutoCloseOutputStream with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseOutputStream with @JavaLang.IsObject::{
  as_object,
}

///|
let m_asset_file_descriptor_auto_close_output_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseOutputStream", b"<init>", b"(Landroid/content/res/AssetFileDescriptor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseOutputStream#AutoCloseOutputStream(android.content.res.AssetFileDescriptor)>
pub fn[T : IsAssetFileDescriptor] AssetFileDescriptor_AutoCloseOutputStream::new(
  fd : T,
) -> AssetFileDescriptor_AutoCloseOutputStream raise @JniRuntime.JniError {
  let made = m_asset_file_descriptor_auto_close_output_stream__new.invoke_new_obj(
    fd.as_asset_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => AssetFileDescriptor_AutoCloseOutputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_asset_file_descriptor_auto_close_output_stream__write : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseOutputStream", b"write", b"([B)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseOutputStream#write(byte[])>
pub fn AssetFileDescriptor_AutoCloseOutputStream::write(
  self : AssetFileDescriptor_AutoCloseOutputStream,
  buffer : @JniRuntime.JByteArray,
) -> Unit raise @JniRuntime.JniError {
  m_asset_file_descriptor_auto_close_output_stream__write.invoke_void_obj(
    self.0,
    buffer.as_jobject(),
  )
  @JniRuntime.check_jni()
}

///|
let m_asset_file_descriptor_auto_close_output_stream__write_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseOutputStream", b"write", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseOutputStream#write(int)>
pub fn AssetFileDescriptor_AutoCloseOutputStream::write_int(
  self : AssetFileDescriptor_AutoCloseOutputStream,
  one_byte : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_asset_file_descriptor_auto_close_output_stream__write_int.invoke_void_i32(
    self.0,
    one_byte,
  )
  @JniRuntime.check_jni()
}

///|
let m_asset_file_descriptor_auto_close_output_stream__write_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseOutputStream", b"write", b"([BII)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseOutputStream#write(byte[],%20int,%20int)>
pub fn AssetFileDescriptor_AutoCloseOutputStream::write_int_int(
  self : AssetFileDescriptor_AutoCloseOutputStream,
  buffer : @JniRuntime.JByteArray,
  offset : Int32,
  count : Int32,
) -> Unit raise @JniRuntime.JniError {
  m_asset_file_descriptor_auto_close_output_stream__write_int_int.invoke_void_obj_i32_i32(
    self.0,
    buffer.as_jobject(),
    offset,
    count,
  )
  @JniRuntime.check_jni()
}

///|
pub fn[T : @JniRuntime.JavaObject] AssetFileDescriptor_AutoCloseOutputStream::cast(
  obj : T,
) -> AssetFileDescriptor_AutoCloseOutputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/android/os/ParcelFileDescriptor.AutoCloseOutputStream#close()>
pub fn AssetFileDescriptor_AutoCloseOutputStream::close(
  self : AssetFileDescriptor_AutoCloseOutputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_parcel_file_descriptor_auto_close_output_stream().close()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#getFD()>
pub fn AssetFileDescriptor_AutoCloseOutputStream::fd(
  self : AssetFileDescriptor_AutoCloseOutputStream,
) -> @JavaIo.FileDescriptor? raise @JniRuntime.JniError {
  self.as_file_output_stream().fd()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#getChannel()>
pub fn AssetFileDescriptor_AutoCloseOutputStream::channel(
  self : AssetFileDescriptor_AutoCloseOutputStream,
) -> @JavaNioChannels.FileChannel? {
  self.as_file_output_stream().channel()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileOutputStream#finalize()>
pub fn AssetFileDescriptor_AutoCloseOutputStream::finalize(
  self : AssetFileDescriptor_AutoCloseOutputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_file_output_stream().finalize()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/OutputStream#flush()>
pub fn AssetFileDescriptor_AutoCloseOutputStream::flush(
  self : AssetFileDescriptor_AutoCloseOutputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_output_stream().flush()
}
