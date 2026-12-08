///|
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics>
/// java: android.hardware.camera2.CameraExtensionCharacteristics
pub struct CameraExtensionCharacteristics(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for CameraExtensionCharacteristics with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for CameraExtensionCharacteristics with fn from_jobject(
  obj,
) {
  CameraExtensionCharacteristics(obj)
}

///|
pub impl @JniRuntime.JavaObject for CameraExtensionCharacteristics with fn static_class_name() {
  Some(b"android/hardware/camera2/CameraExtensionCharacteristics")
}

///|
pub impl Eq for CameraExtensionCharacteristics with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for CameraExtensionCharacteristics with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for CameraExtensionCharacteristics with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend CameraExtensionCharacteristics with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend CameraExtensionCharacteristics with Eq::{equal, not_equal}

///|
pub extend CameraExtensionCharacteristics with Hash::{hash_combine, hash}

///|
pub extend CameraExtensionCharacteristics with Show::{output, to_string}

///|
pub impl @debug.Debug for CameraExtensionCharacteristics with fn to_repr(self) {
  @debug.Repr::opaque_(
    "CameraExtensionCharacteristics",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend CameraExtensionCharacteristics with @debug.Debug::{to_repr}

///|
pub(open) trait IsCameraExtensionCharacteristics {
  fn as_camera_extension_characteristics(Self) -> CameraExtensionCharacteristics
}

///|
pub impl IsCameraExtensionCharacteristics for CameraExtensionCharacteristics with fn as_camera_extension_characteristics(
  self,
) {
  self
}

///|
pub extend CameraExtensionCharacteristics with IsCameraExtensionCharacteristics::{
  as_camera_extension_characteristics,
}

///|
pub impl @JavaLang.IsObject for CameraExtensionCharacteristics with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend CameraExtensionCharacteristics with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#EXTENSION_AUTOMATIC>
pub const CameraExtensionCharacteristics_EXTENSION_AUTOMATIC : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#EXTENSION_BEAUTY>
pub const CameraExtensionCharacteristics_EXTENSION_BEAUTY : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#EXTENSION_BOKEH>
pub const CameraExtensionCharacteristics_EXTENSION_BOKEH : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#EXTENSION_FACE_RETOUCH>
pub const CameraExtensionCharacteristics_EXTENSION_FACE_RETOUCH : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#EXTENSION_HDR>
pub const CameraExtensionCharacteristics_EXTENSION_HDR : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#EXTENSION_NIGHT>
pub const CameraExtensionCharacteristics_EXTENSION_NIGHT : Int32 = 4

///|
let m_camera_extension_characteristics__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"get", b"(ILandroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(ILandroid/hardware/camera2/CameraCharacteristics$Key<TT;>;)TT;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#get(int,%20android.hardware.camera2.CameraCharacteristics.Key)>
pub fn[T : @JniRuntime.JavaObject] CameraExtensionCharacteristics::get(
  self : CameraExtensionCharacteristics,
  extension : Int32,
  key : CameraCharacteristics_Key[T],
) -> T? raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_camera_extension_characteristics__get.invoke_obj_i32_obj(
    self.0,
    extension,
    key.as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(T::from_jobject(obj))
  }
}

///|
pub fn CameraExtensionCharacteristics::get_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_camera_extension_characteristics__get_available_capture_request_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"getAvailableCaptureRequestKeys",
  b"(I)Ljava/util/Set;", false,
)

///|
/// signature: (I)Ljava/util/Set<Landroid/hardware/camera2/CaptureRequest$Key;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#getAvailableCaptureRequestKeys(int)>
pub fn CameraExtensionCharacteristics::get_available_capture_request_keys(
  self : CameraExtensionCharacteristics,
  extension : Int32,
) -> @JavaUtil.Set[CaptureRequest_Key[@JniRuntime.JObject]] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_camera_extension_characteristics__get_available_capture_request_keys.invoke_obj_i32(
    self.0,
    extension,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn CameraExtensionCharacteristics::get_available_capture_request_keys_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_camera_extension_characteristics__get_available_capture_result_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"getAvailableCaptureResultKeys",
  b"(I)Ljava/util/Set;", false,
)

///|
/// signature: (I)Ljava/util/Set<Landroid/hardware/camera2/CaptureResult$Key;>;
/// Since: Android 33 (API 33) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#getAvailableCaptureResultKeys(int)>
pub fn CameraExtensionCharacteristics::get_available_capture_result_keys(
  self : CameraExtensionCharacteristics,
  extension : Int32,
) -> @JavaUtil.Set[CaptureResult_Key[@JniRuntime.JObject]] raise @JniRuntime.JniError {
  @JniRuntime.require_api(33)
  let value = m_camera_extension_characteristics__get_available_capture_result_keys.invoke_obj_i32(
    self.0,
    extension,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn CameraExtensionCharacteristics::get_available_capture_result_keys_available() -> Bool {
  @JniRuntime.api_available(33)
}

///|
let m_camera_extension_characteristics__get_estimated_capture_latency_range_millis : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"getEstimatedCaptureLatencyRangeMillis",
  b"(ILandroid/util/Size;I)Landroid/util/Range;", false,
)

///|
/// signature: (ILandroid/util/Size;I)Landroid/util/Range<Ljava/lang/Long;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#getEstimatedCaptureLatencyRangeMillis(int,%20android.util.Size,%20int)>
pub fn[T : @AndroidUtil.IsSize] CameraExtensionCharacteristics::get_estimated_capture_latency_range_millis(
  self : CameraExtensionCharacteristics,
  extension : Int32,
  capture_output_size : T,
  format : Int32,
) -> @AndroidUtil.Range[@JavaLang.Long]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let args = m_camera_extension_characteristics__get_estimated_capture_latency_range_millis.borrow_args(
    3,
  )
  args.set_i32(0, extension)
  let held1 = capture_output_size.as_size().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, format)
  let value = m_camera_extension_characteristics__get_estimated_capture_latency_range_millis.invoke_obj(
    self.0,
    args,
  )
  m_camera_extension_characteristics__get_estimated_capture_latency_range_millis.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => None
    Some(obj) => Some(@AndroidUtil.Range::from_jobject(obj))
  }
}

///|
pub fn CameraExtensionCharacteristics::get_estimated_capture_latency_range_millis_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_characteristics__get_extension_supported_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"getExtensionSupportedSizes",
  b"(ILjava/lang/Class;)Ljava/util/List;", false,
)

///|
/// signature: <T:Ljava/lang/Object;>(ILjava/lang/Class<TT;>;)Ljava/util/List<Landroid/util/Size;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#getExtensionSupportedSizes(int,%20java.lang.Class)>
pub fn[W : @JavaLang.IsClass] CameraExtensionCharacteristics::get_extension_supported_sizes(
  self : CameraExtensionCharacteristics,
  extension : Int32,
  klass : W,
) -> @JavaUtil.List[@AndroidUtil.Size] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_camera_extension_characteristics__get_extension_supported_sizes.invoke_obj_i32_obj(
    self.0,
    extension,
    klass.as_class().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn CameraExtensionCharacteristics::get_extension_supported_sizes_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_characteristics__get_extension_supported_sizes_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"getExtensionSupportedSizes",
  b"(II)Ljava/util/List;", false,
)

///|
/// signature: (II)Ljava/util/List<Landroid/util/Size;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#getExtensionSupportedSizes(int,%20int)>
pub fn CameraExtensionCharacteristics::get_extension_supported_sizes_int(
  self : CameraExtensionCharacteristics,
  extension : Int32,
  format : Int32,
) -> @JavaUtil.List[@AndroidUtil.Size] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_camera_extension_characteristics__get_extension_supported_sizes_int.invoke_obj_i32_i32(
    self.0,
    extension,
    format,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn CameraExtensionCharacteristics::get_extension_supported_sizes_int_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
let m_camera_extension_characteristics__get_keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"getKeys", b"(I)Ljava/util/Set;",
  false,
)

///|
/// signature: (I)Ljava/util/Set<Landroid/hardware/camera2/CameraCharacteristics$Key;>;
/// Since: Android 15 (API 35) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#getKeys(int)>
pub fn CameraExtensionCharacteristics::get_keys(
  self : CameraExtensionCharacteristics,
  extension : Int32,
) -> @JavaUtil.Set[CameraCharacteristics_Key[@JniRuntime.JObject]] raise @JniRuntime.JniError {
  @JniRuntime.require_api(35)
  let value = m_camera_extension_characteristics__get_keys.invoke_obj_i32(
    self.0,
    extension,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
pub fn CameraExtensionCharacteristics::get_keys_available() -> Bool {
  @JniRuntime.api_available(35)
}

///|
let m_camera_extension_characteristics__get_postview_supported_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"getPostviewSupportedSizes",
  b"(ILandroid/util/Size;I)Ljava/util/List;", false,
)

///|
/// signature: (ILandroid/util/Size;I)Ljava/util/List<Landroid/util/Size;>;
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#getPostviewSupportedSizes(int,%20android.util.Size,%20int)>
pub fn[T : @AndroidUtil.IsSize] CameraExtensionCharacteristics::get_postview_supported_sizes(
  self : CameraExtensionCharacteristics,
  extension : Int32,
  capture_size : T,
  format : Int32,
) -> @JavaUtil.List[@AndroidUtil.Size] raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let args = m_camera_extension_characteristics__get_postview_supported_sizes.borrow_args(
    3,
  )
  args.set_i32(0, extension)
  let held1 = capture_size.as_size().as_jobject()
  args.set_obj(1, held1)
  args.set_i32(2, format)
  let value = m_camera_extension_characteristics__get_postview_supported_sizes.invoke_obj(
    self.0,
    args,
  )
  m_camera_extension_characteristics__get_postview_supported_sizes.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn CameraExtensionCharacteristics::get_postview_supported_sizes_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_camera_extension_characteristics__is_capture_process_progress_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"isCaptureProcessProgressAvailable",
  b"(I)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#isCaptureProcessProgressAvailable(int)>
pub fn CameraExtensionCharacteristics::is_capture_process_progress_available(
  self : CameraExtensionCharacteristics,
  extension : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_camera_extension_characteristics__is_capture_process_progress_available.invoke_bool_i32(
    self.0,
    extension,
  )
  value
}

///|
pub fn CameraExtensionCharacteristics::is_capture_process_progress_available_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_camera_extension_characteristics__is_postview_available : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"isPostviewAvailable",
  b"(I)Z", false,
)

///|
/// Since: Android 14 (API 34) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#isPostviewAvailable(int)>
pub fn CameraExtensionCharacteristics::is_postview_available(
  self : CameraExtensionCharacteristics,
  extension : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(34)
  let value = m_camera_extension_characteristics__is_postview_available.invoke_bool_i32(
    self.0,
    extension,
  )
  value
}

///|
pub fn CameraExtensionCharacteristics::is_postview_available_available() -> Bool {
  @JniRuntime.api_available(34)
}

///|
let m_camera_extension_characteristics__supported_extensions : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/CameraExtensionCharacteristics", b"getSupportedExtensions",
  b"()Ljava/util/List;", false,
)

///|
/// signature: ()Ljava/util/List<Ljava/lang/Integer;>;
/// Since: Android 31 (API 31) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/CameraExtensionCharacteristics#getSupportedExtensions()>
pub fn CameraExtensionCharacteristics::supported_extensions(
  self : CameraExtensionCharacteristics,
) -> @JavaUtil.List[@JavaLang.Integer] raise @JniRuntime.JniError {
  @JniRuntime.require_api(31)
  let value = m_camera_extension_characteristics__supported_extensions.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
pub fn CameraExtensionCharacteristics::supported_extensions_available() -> Bool {
  @JniRuntime.api_available(31)
}

///|
pub fn[T : @JniRuntime.JavaObject] CameraExtensionCharacteristics::cast(
  obj : T,
) -> CameraExtensionCharacteristics? {
  @JniRuntime.cast(obj.as_jobject())
}
