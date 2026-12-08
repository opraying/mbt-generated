///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/MultiResolutionImageReader>
/// java: android.hardware.camera2.MultiResolutionImageReader
pub struct MultiResolutionImageReader(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MultiResolutionImageReader with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MultiResolutionImageReader with fn from_jobject(
  obj,
) {
  MultiResolutionImageReader(obj)
}

///|
pub impl @JniRuntime.JavaObject for MultiResolutionImageReader with fn static_class_name() {
  Some(b"android/hardware/camera2/MultiResolutionImageReader")
}

///|
pub impl Eq for MultiResolutionImageReader with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MultiResolutionImageReader with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MultiResolutionImageReader with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MultiResolutionImageReader with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MultiResolutionImageReader with Eq::{equal, not_equal}

///|
pub extend MultiResolutionImageReader with Hash::{hash_combine, hash}

///|
pub extend MultiResolutionImageReader with Show::{output, to_string}

///|
pub impl @debug.Debug for MultiResolutionImageReader with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MultiResolutionImageReader",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MultiResolutionImageReader with @debug.Debug::{to_repr}

///|
pub(open) trait IsMultiResolutionImageReader {
  fn as_multi_resolution_image_reader(Self) -> MultiResolutionImageReader
}

///|
pub impl IsMultiResolutionImageReader for MultiResolutionImageReader with fn as_multi_resolution_image_reader(
  self,
) {
  self
}

///|
pub extend MultiResolutionImageReader with IsMultiResolutionImageReader::{
  as_multi_resolution_image_reader,
}

///|
pub impl @JavaLang.IsAutoCloseable for MultiResolutionImageReader with fn as_auto_closeable(
  self,
) {
  @JavaLang.AutoCloseable::from_jobject(self.0)
}

///|
pub extend MultiResolutionImageReader with @JavaLang.IsAutoCloseable::{
  as_auto_closeable,
}

///|
pub impl @JavaLang.IsObject for MultiResolutionImageReader with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MultiResolutionImageReader with @JavaLang.IsObject::{as_object}

///|
let m_multi_resolution_image_reader__close : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/MultiResolutionImageReader", b"close", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/MultiResolutionImageReader#close()>
pub fn MultiResolutionImageReader::close(
  self : MultiResolutionImageReader,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_multi_resolution_image_reader__close.invoke_void_0(self.0)
}

///|
pub fn MultiResolutionImageReader::close_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_image_reader__finalize : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/MultiResolutionImageReader", b"finalize", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/MultiResolutionImageReader#finalize()>
pub fn MultiResolutionImageReader::finalize(
  self : MultiResolutionImageReader,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_multi_resolution_image_reader__finalize.invoke_void_0(self.0)
}

///|
pub fn MultiResolutionImageReader::finalize_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_image_reader__flush : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/MultiResolutionImageReader", b"flush", b"()V", false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/MultiResolutionImageReader#flush()>
pub fn MultiResolutionImageReader::flush(
  self : MultiResolutionImageReader,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  m_multi_resolution_image_reader__flush.invoke_void_0(self.0)
}

///|
pub fn MultiResolutionImageReader::flush_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_image_reader__get_stream_info_for_image_reader : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/MultiResolutionImageReader", b"getStreamInfoForImageReader",
  b"(Landroid/media/ImageReader;)Landroid/hardware/camera2/params/MultiResolutionStreamInfo;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/MultiResolutionImageReader#getStreamInfoForImageReader(android.media.ImageReader)>
pub fn MultiResolutionImageReader::get_stream_info_for_image_reader(
  self : MultiResolutionImageReader,
  reader : @JniRuntime.JObject,
) -> @AndroidHardwareCamera2Params.MultiResolutionStreamInfo raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_image_reader__get_stream_info_for_image_reader.invoke_obj_obj(
    self.0,
    reader.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidHardwareCamera2Params.MultiResolutionStreamInfo::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidHardwareCamera2Params.MultiResolutionStreamInfo::from_jobject(obj)
  }
}

///|
pub fn MultiResolutionImageReader::get_stream_info_for_image_reader_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_image_reader__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/MultiResolutionImageReader", b"<init>", b"(Ljava/util/Collection;II)V",
  false,
)

///|
/// signature: (Ljava/util/Collection<Landroid/hardware/camera2/params/MultiResolutionStreamInfo;>;II)V
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/MultiResolutionImageReader#MultiResolutionImageReader(java.util.Collection,%20int,%20int)>
pub fn[T : @JavaUtil.IsCollection] MultiResolutionImageReader::new(
  streams : T,
  format : Int32,
  max_images : Int32,
) -> MultiResolutionImageReader raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_multi_resolution_image_reader__new.borrow_args(3)
  let held0 = streams.as_collection().as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, format)
  args.set_i32(2, max_images)
  let made = m_multi_resolution_image_reader__new.invoke_new(args)
  m_multi_resolution_image_reader__new.release_args()
  @JniRuntime.keepalive(held0)
  match made {
    Some(obj) => MultiResolutionImageReader::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MultiResolutionImageReader::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
pub fn MultiResolutionImageReader::new_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_image_reader__set_on_image_available_listener : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/MultiResolutionImageReader", b"setOnImageAvailableListener",
  b"(Landroid/media/ImageReader$OnImageAvailableListener;Ljava/util/concurrent/Executor;)V",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/MultiResolutionImageReader#setOnImageAvailableListener(android.media.ImageReader.OnImageAvailableListener,%20java.util.concurrent.Executor)>
pub fn[T : @JavaUtilConcurrent.IsExecutor] MultiResolutionImageReader::set_on_image_available_listener(
  self : MultiResolutionImageReader,
  listener : @JniRuntime.JObject?,
  executor : T?,
) -> Unit raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let held0 = match listener {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_jobject()
  }
  let held1 = match executor {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_executor().as_jobject()
  }
  m_multi_resolution_image_reader__set_on_image_available_listener.invoke_void_obj_obj(
    self.0,
    held0,
    held1,
  )
}

///|
pub fn MultiResolutionImageReader::set_on_image_available_listener_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_multi_resolution_image_reader__surface : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/MultiResolutionImageReader", b"getSurface", b"()Landroid/view/Surface;",
  false,
)

///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/MultiResolutionImageReader#getSurface()>
pub fn MultiResolutionImageReader::surface(
  self : MultiResolutionImageReader,
) -> @AndroidView.Surface raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_multi_resolution_image_reader__surface.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidView.Surface::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @AndroidView.Surface::from_jobject(obj)
  }
}

///|
pub fn MultiResolutionImageReader::surface_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] MultiResolutionImageReader::cast(
  obj : T,
) -> MultiResolutionImageReader? {
  @JniRuntime.cast(obj.as_jobject())
}
