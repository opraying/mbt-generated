///|
/// An InputStream you can create on a ParcelFileDescriptor, which will take care of calling `ParcelFileDescriptor#close` ParcelFileDescriptor.close()} for you when the stream is closed.
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream>
/// java: android.content.res.AssetFileDescriptor$AutoCloseInputStream
pub struct AssetFileDescriptor_AutoCloseInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AssetFileDescriptor_AutoCloseInputStream with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AssetFileDescriptor_AutoCloseInputStream with fn from_jobject(
  obj,
) {
  AssetFileDescriptor_AutoCloseInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for AssetFileDescriptor_AutoCloseInputStream with fn static_class_name() {
  Some(b"android/content/res/AssetFileDescriptor$AutoCloseInputStream")
}

///|
pub impl Eq for AssetFileDescriptor_AutoCloseInputStream with fn equal(
  self,
  other,
) {
  self.0 == other.0
}

///|
pub impl Hash for AssetFileDescriptor_AutoCloseInputStream with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AssetFileDescriptor_AutoCloseInputStream with fn output(
  self,
  logger,
) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with Eq::{equal, not_equal}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with Hash::{
  hash_combine,
  hash,
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with Show::{
  output,
  to_string,
}

///|
pub impl @debug.Debug for AssetFileDescriptor_AutoCloseInputStream with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "AssetFileDescriptor_AutoCloseInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsAssetFileDescriptor_AutoCloseInputStream {
  fn as_asset_file_descriptor_auto_close_input_stream(Self) -> AssetFileDescriptor_AutoCloseInputStream
}

///|
pub impl IsAssetFileDescriptor_AutoCloseInputStream for AssetFileDescriptor_AutoCloseInputStream with fn as_asset_file_descriptor_auto_close_input_stream(
  self,
) {
  self
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with IsAssetFileDescriptor_AutoCloseInputStream::{
  as_asset_file_descriptor_auto_close_input_stream,
}

///|
pub impl @AndroidOs.IsParcelFileDescriptor_AutoCloseInputStream for AssetFileDescriptor_AutoCloseInputStream with fn as_parcel_file_descriptor_auto_close_input_stream(
  self,
) {
  @AndroidOs.ParcelFileDescriptor_AutoCloseInputStream::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with @AndroidOs.IsParcelFileDescriptor_AutoCloseInputStream::{
  as_parcel_file_descriptor_auto_close_input_stream,
}

///|
pub impl @JavaIo.IsCloseable for AssetFileDescriptor_AutoCloseInputStream with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with @JavaIo.IsCloseable::{
  as_closeable,
}

///|
pub impl @JavaIo.IsFileInputStream for AssetFileDescriptor_AutoCloseInputStream with fn as_file_input_stream(
  self,
) {
  @JavaIo.FileInputStream::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with @JavaIo.IsFileInputStream::{
  as_file_input_stream,
}

///|
pub impl @JavaIo.IsInputStream for AssetFileDescriptor_AutoCloseInputStream with fn as_input_stream(
  self,
) {
  @JavaIo.InputStream::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with @JavaIo.IsInputStream::{
  as_input_stream,
}

///|
pub impl @JavaLang.IsAutoCloseable for AssetFileDescriptor_AutoCloseInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for AssetFileDescriptor_AutoCloseInputStream with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AssetFileDescriptor_AutoCloseInputStream with @JavaLang.IsObject::{
  as_object,
}

///|
let m_asset_file_descriptor_auto_close_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"available",
  b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#available()>
pub fn AssetFileDescriptor_AutoCloseInputStream::available(
  self : AssetFileDescriptor_AutoCloseInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_asset_file_descriptor_auto_close_input_stream__available.invoke_i32_0(
    self.0,
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_asset_file_descriptor_auto_close_input_stream__channel : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"getChannel",
  b"()Ljava/nio/channels/FileChannel;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#getChannel()>
pub fn AssetFileDescriptor_AutoCloseInputStream::channel(
  self : AssetFileDescriptor_AutoCloseInputStream,
) -> @JavaNioChannels.FileChannel? {
  let value = m_asset_file_descriptor_auto_close_input_stream__channel.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaNioChannels.FileChannel::from_jobject(obj))
  }
}

///|
let m_asset_file_descriptor_auto_close_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"close", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#close()>
pub fn AssetFileDescriptor_AutoCloseInputStream::close(
  self : AssetFileDescriptor_AutoCloseInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_asset_file_descriptor_auto_close_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_asset_file_descriptor_auto_close_input_stream__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"mark", b"(I)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#mark(int)>
pub fn AssetFileDescriptor_AutoCloseInputStream::mark(
  self : AssetFileDescriptor_AutoCloseInputStream,
  readlimit : Int32,
) -> Unit {
  m_asset_file_descriptor_auto_close_input_stream__mark.invoke_void_i32(
    self.0,
    readlimit,
  )
}

///|
let m_asset_file_descriptor_auto_close_input_stream__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"markSupported",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#markSupported()>
pub fn AssetFileDescriptor_AutoCloseInputStream::mark_supported(
  self : AssetFileDescriptor_AutoCloseInputStream,
) -> Bool {
  let value = m_asset_file_descriptor_auto_close_input_stream__mark_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_asset_file_descriptor_auto_close_input_stream__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"<init>", b"(Landroid/content/res/AssetFileDescriptor;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#AutoCloseInputStream(android.content.res.AssetFileDescriptor)>
pub fn[T : IsAssetFileDescriptor] AssetFileDescriptor_AutoCloseInputStream::new(
  fd : T,
) -> AssetFileDescriptor_AutoCloseInputStream raise @JniRuntime.JniError {
  let made = m_asset_file_descriptor_auto_close_input_stream__new.invoke_new_obj(
    fd.as_asset_file_descriptor().as_jobject(),
  )
  match made {
    Some(obj) => AssetFileDescriptor_AutoCloseInputStream::from_jobject(obj)
    None => {
      @JniRuntime.check_jni()
      raise @JniRuntime.Missing
    }
  }
}

///|
let m_asset_file_descriptor_auto_close_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"read", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#read()>
pub fn AssetFileDescriptor_AutoCloseInputStream::read(
  self : AssetFileDescriptor_AutoCloseInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_asset_file_descriptor_auto_close_input_stream__read.invoke_i32_0(
    self.0,
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_asset_file_descriptor_auto_close_input_stream__read_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"read", b"([B)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#read(byte[])>
pub fn AssetFileDescriptor_AutoCloseInputStream::read_array_byte(
  self : AssetFileDescriptor_AutoCloseInputStream,
  buffer : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_asset_file_descriptor_auto_close_input_stream__read_array_byte.invoke_i32_obj(
    self.0,
    buffer.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_asset_file_descriptor_auto_close_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"read", b"([BII)I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#read(byte[],%20int,%20int)>
pub fn AssetFileDescriptor_AutoCloseInputStream::read_array_byte_int_int(
  self : AssetFileDescriptor_AutoCloseInputStream,
  buffer : @JniRuntime.JByteArray,
  offset : Int32,
  count : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_asset_file_descriptor_auto_close_input_stream__read_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = buffer.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, count)
  let value = m_asset_file_descriptor_auto_close_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_asset_file_descriptor_auto_close_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_asset_file_descriptor_auto_close_input_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"reset", b"()V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#reset()>
pub fn AssetFileDescriptor_AutoCloseInputStream::reset(
  self : AssetFileDescriptor_AutoCloseInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_asset_file_descriptor_auto_close_input_stream__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_asset_file_descriptor_auto_close_input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetFileDescriptor$AutoCloseInputStream", b"skip", b"(J)J",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetFileDescriptor.AutoCloseInputStream#skip(long)>
pub fn AssetFileDescriptor_AutoCloseInputStream::skip(
  self : AssetFileDescriptor_AutoCloseInputStream,
  count : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_asset_file_descriptor_auto_close_input_stream__skip.borrow_args(
    1,
  )
  args.set_i64(0, count)
  let value = m_asset_file_descriptor_auto_close_input_stream__skip.invoke_i64(
    self.0,
    args,
  )
  m_asset_file_descriptor_auto_close_input_stream__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AssetFileDescriptor_AutoCloseInputStream::cast(
  obj : T,
) -> AssetFileDescriptor_AutoCloseInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#getFD()>
pub fn AssetFileDescriptor_AutoCloseInputStream::fd(
  self : AssetFileDescriptor_AutoCloseInputStream,
) -> @JavaIo.FileDescriptor? raise @JniRuntime.JniError {
  self.as_file_input_stream().fd()
}

///|
/// Docs: <https://developer.android.com/reference/java/io/FileInputStream#finalize()>
pub fn AssetFileDescriptor_AutoCloseInputStream::finalize(
  self : AssetFileDescriptor_AutoCloseInputStream,
) -> Unit raise @JniRuntime.JniError {
  self.as_file_input_stream().finalize()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn AssetFileDescriptor_AutoCloseInputStream::read_all_bytes(
  self : AssetFileDescriptor_AutoCloseInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn AssetFileDescriptor_AutoCloseInputStream::read_n_bytes(
  self : AssetFileDescriptor_AutoCloseInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn AssetFileDescriptor_AutoCloseInputStream::read_n_bytes_array_byte_int_int(
  self : AssetFileDescriptor_AutoCloseInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn AssetFileDescriptor_AutoCloseInputStream::skip_n_bytes(
  self : AssetFileDescriptor_AutoCloseInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : @JavaIo.IsOutputStream] AssetFileDescriptor_AutoCloseInputStream::transfer_to(
  self : AssetFileDescriptor_AutoCloseInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
