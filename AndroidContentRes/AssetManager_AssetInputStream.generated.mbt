///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream>
/// java: android.content.res.AssetManager$AssetInputStream
pub struct AssetManager_AssetInputStream(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for AssetManager_AssetInputStream with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for AssetManager_AssetInputStream with fn from_jobject(
  obj,
) {
  AssetManager_AssetInputStream(obj)
}

///|
pub impl @JniRuntime.JavaObject for AssetManager_AssetInputStream with fn static_class_name() {
  Some(b"android/content/res/AssetManager$AssetInputStream")
}

///|
pub impl Eq for AssetManager_AssetInputStream with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for AssetManager_AssetInputStream with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for AssetManager_AssetInputStream with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend AssetManager_AssetInputStream with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend AssetManager_AssetInputStream with Eq::{equal, not_equal}

///|
pub extend AssetManager_AssetInputStream with Hash::{hash_combine, hash}

///|
pub extend AssetManager_AssetInputStream with Show::{output, to_string}

///|
pub impl @debug.Debug for AssetManager_AssetInputStream with fn to_repr(self) {
  @debug.Repr::opaque_(
    "AssetManager_AssetInputStream",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend AssetManager_AssetInputStream with @debug.Debug::{to_repr}

///|
pub(open) trait IsAssetManager_AssetInputStream {
  fn as_asset_manager_asset_input_stream(Self) -> AssetManager_AssetInputStream
}

///|
pub impl IsAssetManager_AssetInputStream for AssetManager_AssetInputStream with fn as_asset_manager_asset_input_stream(
  self,
) {
  self
}

///|
pub extend AssetManager_AssetInputStream with IsAssetManager_AssetInputStream::{
  as_asset_manager_asset_input_stream,
}

///|
pub impl @JavaIo.IsCloseable for AssetManager_AssetInputStream with fn as_closeable(
  self,
) {
  @JavaIo.Closeable::from_jobject(self.0)
}

///|
pub extend AssetManager_AssetInputStream with @JavaIo.IsCloseable::{
  as_closeable,
}

///|
pub impl @JavaIo.IsInputStream for AssetManager_AssetInputStream with fn as_input_stream(
  self,
) {
  @JavaIo.InputStream::from_jobject(self.0)
}

///|
pub extend AssetManager_AssetInputStream with @JavaIo.IsInputStream::{
  as_input_stream,
}

///|
pub impl @JavaLang.IsAutoCloseable for AssetManager_AssetInputStream with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend AssetManager_AssetInputStream with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for AssetManager_AssetInputStream with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend AssetManager_AssetInputStream with @JavaLang.IsObject::{as_object}

///|
let m_asset_manager_asset_input_stream__available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager$AssetInputStream", b"available", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream#available()>
pub fn AssetManager_AssetInputStream::available(
  self : AssetManager_AssetInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_asset_manager_asset_input_stream__available.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_asset_manager_asset_input_stream__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager$AssetInputStream", b"close", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream#close()>
pub fn AssetManager_AssetInputStream::close(
  self : AssetManager_AssetInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_asset_manager_asset_input_stream__close.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_asset_manager_asset_input_stream__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager$AssetInputStream", b"finalize", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream#finalize()>
pub fn AssetManager_AssetInputStream::finalize(
  self : AssetManager_AssetInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_asset_manager_asset_input_stream__finalize.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_asset_manager_asset_input_stream__mark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager$AssetInputStream", b"mark", b"(I)V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream#mark(int)>
pub fn AssetManager_AssetInputStream::mark(
  self : AssetManager_AssetInputStream,
  readlimit : Int32,
) -> Unit {
  m_asset_manager_asset_input_stream__mark.invoke_void_i32(self.0, readlimit)
}

///|
let m_asset_manager_asset_input_stream__mark_supported : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager$AssetInputStream", b"markSupported", b"()Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream#markSupported()>
pub fn AssetManager_AssetInputStream::mark_supported(
  self : AssetManager_AssetInputStream,
) -> Bool {
  let value = m_asset_manager_asset_input_stream__mark_supported.invoke_bool_0(
    self.0,
  )
  value
}

///|
let m_asset_manager_asset_input_stream__read : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager$AssetInputStream", b"read", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream#read()>
pub fn AssetManager_AssetInputStream::read(
  self : AssetManager_AssetInputStream,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_asset_manager_asset_input_stream__read.invoke_i32_0(self.0)
  @JniRuntime.check_jni()
  value
}

///|
let m_asset_manager_asset_input_stream__read_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager$AssetInputStream", b"read", b"([B)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream#read(byte[])>
pub fn AssetManager_AssetInputStream::read_array_byte(
  self : AssetManager_AssetInputStream,
  b : @JniRuntime.JByteArray,
) -> Int32 raise @JniRuntime.JniError {
  let value = m_asset_manager_asset_input_stream__read_array_byte.invoke_i32_obj(
    self.0,
    b.as_jobject(),
  )
  @JniRuntime.check_jni()
  value
}

///|
let m_asset_manager_asset_input_stream__read_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager$AssetInputStream", b"read", b"([BII)I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream#read(byte[],%20int,%20int)>
pub fn AssetManager_AssetInputStream::read_array_byte_int_int(
  self : AssetManager_AssetInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  let args = m_asset_manager_asset_input_stream__read_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = b.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, off)
  args.set_i32(2, len)
  let value = m_asset_manager_asset_input_stream__read_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_asset_manager_asset_input_stream__read_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.check_jni()
  value
}

///|
let m_asset_manager_asset_input_stream__reset : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager$AssetInputStream", b"reset", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream#reset()>
pub fn AssetManager_AssetInputStream::reset(
  self : AssetManager_AssetInputStream,
) -> Unit raise @JniRuntime.JniError {
  m_asset_manager_asset_input_stream__reset.invoke_void_0(self.0)
  @JniRuntime.check_jni()
}

///|
let m_asset_manager_asset_input_stream__skip : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/content/res/AssetManager$AssetInputStream", b"skip", b"(J)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/content/res/AssetManager.AssetInputStream#skip(long)>
pub fn AssetManager_AssetInputStream::skip(
  self : AssetManager_AssetInputStream,
  n : Int64,
) -> Int64 raise @JniRuntime.JniError {
  let args = m_asset_manager_asset_input_stream__skip.borrow_args(1)
  args.set_i64(0, n)
  let value = m_asset_manager_asset_input_stream__skip.invoke_i64(self.0, args)
  m_asset_manager_asset_input_stream__skip.release_args()
  @JniRuntime.check_jni()
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] AssetManager_AssetInputStream::cast(
  obj : T,
) -> AssetManager_AssetInputStream? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readAllBytes()>
pub fn AssetManager_AssetInputStream::read_all_bytes(
  self : AssetManager_AssetInputStream,
) -> @JniRuntime.JByteArray raise @JniRuntime.JniError {
  self.as_input_stream().read_all_bytes()
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(int)>
pub fn AssetManager_AssetInputStream::read_n_bytes(
  self : AssetManager_AssetInputStream,
  len : Int32,
) -> @JniRuntime.JByteArray? raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes(len)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#readNBytes(byte[],%20int,%20int)>
pub fn AssetManager_AssetInputStream::read_n_bytes_array_byte_int_int(
  self : AssetManager_AssetInputStream,
  b : @JniRuntime.JByteArray,
  off : Int32,
  len : Int32,
) -> Int32 raise @JniRuntime.JniError {
  self.as_input_stream().read_n_bytes_array_byte_int_int(b, off, len)
}

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#skipNBytes(long)>
pub fn AssetManager_AssetInputStream::skip_n_bytes(
  self : AssetManager_AssetInputStream,
  n : Int64,
) -> Unit raise @JniRuntime.JniError {
  self.as_input_stream().skip_n_bytes(n)
}

///|
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/java/io/InputStream#transferTo(java.io.OutputStream)>
pub fn[T : @JavaIo.IsOutputStream] AssetManager_AssetInputStream::transfer_to(
  self : AssetManager_AssetInputStream,
  out : T,
) -> Int64 raise @JniRuntime.JniError {
  self.as_input_stream().transfer_to(out)
}
