///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap>
/// java: android.hardware.camera2.params.RecommendedStreamConfigurationMap
pub struct RecommendedStreamConfigurationMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for RecommendedStreamConfigurationMap with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for RecommendedStreamConfigurationMap with fn from_jobject(
  obj,
) {
  RecommendedStreamConfigurationMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for RecommendedStreamConfigurationMap with fn static_class_name() {
  Some(b"android/hardware/camera2/params/RecommendedStreamConfigurationMap")
}

///|
pub impl Eq for RecommendedStreamConfigurationMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for RecommendedStreamConfigurationMap with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for RecommendedStreamConfigurationMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend RecommendedStreamConfigurationMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend RecommendedStreamConfigurationMap with Eq::{equal, not_equal}

///|
pub extend RecommendedStreamConfigurationMap with Hash::{hash_combine, hash}

///|
pub extend RecommendedStreamConfigurationMap with Show::{output, to_string}

///|
pub impl @debug.Debug for RecommendedStreamConfigurationMap with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "RecommendedStreamConfigurationMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend RecommendedStreamConfigurationMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsRecommendedStreamConfigurationMap {
  fn as_recommended_stream_configuration_map(Self) -> RecommendedStreamConfigurationMap
}

///|
pub impl IsRecommendedStreamConfigurationMap for RecommendedStreamConfigurationMap with fn as_recommended_stream_configuration_map(
  self,
) {
  self
}

///|
pub extend RecommendedStreamConfigurationMap with IsRecommendedStreamConfigurationMap::{
  as_recommended_stream_configuration_map,
}

///|
pub impl @JavaLang.IsObject for RecommendedStreamConfigurationMap with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend RecommendedStreamConfigurationMap with @JavaLang.IsObject::{
  as_object,
}

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#USECASE_10BIT_OUTPUT>
pub const RecommendedStreamConfigurationMap_USECASE_10BIT_OUTPUT : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#USECASE_LOW_LATENCY_SNAPSHOT>
pub const RecommendedStreamConfigurationMap_USECASE_LOW_LATENCY_SNAPSHOT : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#USECASE_PREVIEW>
pub const RecommendedStreamConfigurationMap_USECASE_PREVIEW : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#USECASE_RAW>
pub const RecommendedStreamConfigurationMap_USECASE_RAW : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#USECASE_RECORD>
pub const RecommendedStreamConfigurationMap_USECASE_RECORD : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#USECASE_SNAPSHOT>
pub const RecommendedStreamConfigurationMap_USECASE_SNAPSHOT : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#USECASE_VIDEO_SNAPSHOT>
pub const RecommendedStreamConfigurationMap_USECASE_VIDEO_SNAPSHOT : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#USECASE_ZSL>
pub const RecommendedStreamConfigurationMap_USECASE_ZSL : Int32 = 4

///|
let m_recommended_stream_configuration_map__get_high_resolution_output_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getHighResolutionOutputSizes",
  b"(I)Ljava/util/Set;", false,
)

///|
/// signature: (I)Ljava/util/Set<Landroid/util/Size;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getHighResolutionOutputSizes(int)>
pub fn RecommendedStreamConfigurationMap::get_high_resolution_output_sizes(
  self : RecommendedStreamConfigurationMap,
  format : Int32,
) -> @JavaUtil.Set[@AndroidUtil.Size]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__get_high_resolution_output_sizes.invoke_obj_i32(
    self.0,
    format,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn RecommendedStreamConfigurationMap::get_high_resolution_output_sizes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__get_high_speed_video_fps_ranges_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getHighSpeedVideoFpsRangesFor",
  b"(Landroid/util/Size;)Ljava/util/Set;", false,
)

///|
/// signature: (Landroid/util/Size;)Ljava/util/Set<Landroid/util/Range<Ljava/lang/Integer;>;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getHighSpeedVideoFpsRangesFor(android.util.Size)>
pub fn[T : @AndroidUtil.IsSize] RecommendedStreamConfigurationMap::get_high_speed_video_fps_ranges_for(
  self : RecommendedStreamConfigurationMap,
  size : T,
) -> @JavaUtil.Set[@AndroidUtil.Range[@JavaLang.Integer]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__get_high_speed_video_fps_ranges_for.invoke_obj_obj(
    self.0,
    size.as_size().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn RecommendedStreamConfigurationMap::get_high_speed_video_fps_ranges_for_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__get_high_speed_video_sizes_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getHighSpeedVideoSizesFor",
  b"(Landroid/util/Range;)Ljava/util/Set;", false,
)

///|
/// signature: (Landroid/util/Range<Ljava/lang/Integer;>;)Ljava/util/Set<Landroid/util/Size;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getHighSpeedVideoSizesFor(android.util.Range)>
pub fn[T : @AndroidUtil.IsRange] RecommendedStreamConfigurationMap::get_high_speed_video_sizes_for(
  self : RecommendedStreamConfigurationMap,
  fps_range : T,
) -> @JavaUtil.Set[@AndroidUtil.Size]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__get_high_speed_video_sizes_for.invoke_obj_obj(
    self.0,
    fps_range.as_range().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn RecommendedStreamConfigurationMap::get_high_speed_video_sizes_for_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__get_input_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getInputSizes",
  b"(I)Ljava/util/Set;", false,
)

///|
/// signature: (I)Ljava/util/Set<Landroid/util/Size;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getInputSizes(int)>
pub fn RecommendedStreamConfigurationMap::get_input_sizes(
  self : RecommendedStreamConfigurationMap,
  format : Int32,
) -> @JavaUtil.Set[@AndroidUtil.Size]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__get_input_sizes.invoke_obj_i32(
    self.0,
    format,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn RecommendedStreamConfigurationMap::get_input_sizes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__get_output_min_frame_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getOutputMinFrameDuration",
  b"(Ljava/lang/Class;Landroid/util/Size;)J", false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;Landroid/util/Size;)J
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getOutputMinFrameDuration(java.lang.Class,%20android.util.Size)>
pub fn[T0 : @JavaLang.IsClass, T1 : @AndroidUtil.IsSize] RecommendedStreamConfigurationMap::get_output_min_frame_duration(
  self : RecommendedStreamConfigurationMap,
  klass : T0,
  size : T1,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recommended_stream_configuration_map__get_output_min_frame_duration.borrow_args(
    2,
  )
  let held0 = klass.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let value = m_recommended_stream_configuration_map__get_output_min_frame_duration.invoke_i64(
    self.0,
    args,
  )
  m_recommended_stream_configuration_map__get_output_min_frame_duration.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn RecommendedStreamConfigurationMap::get_output_min_frame_duration_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__get_output_min_frame_duration_int_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getOutputMinFrameDuration",
  b"(ILandroid/util/Size;)J", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getOutputMinFrameDuration(int,%20android.util.Size)>
pub fn[T : @AndroidUtil.IsSize] RecommendedStreamConfigurationMap::get_output_min_frame_duration_int_size(
  self : RecommendedStreamConfigurationMap,
  format : Int32,
  size : T,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recommended_stream_configuration_map__get_output_min_frame_duration_int_size.borrow_args(
    2,
  )
  args.set_i32(0, format)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let value = m_recommended_stream_configuration_map__get_output_min_frame_duration_int_size.invoke_i64(
    self.0,
    args,
  )
  m_recommended_stream_configuration_map__get_output_min_frame_duration_int_size.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn RecommendedStreamConfigurationMap::get_output_min_frame_duration_int_size_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__get_output_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getOutputSizes",
  b"(Ljava/lang/Class;)Ljava/util/Set;", false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)Ljava/util/Set<Landroid/util/Size;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getOutputSizes(java.lang.Class)>
pub fn[W : @JavaLang.IsClass] RecommendedStreamConfigurationMap::get_output_sizes(
  self : RecommendedStreamConfigurationMap,
  klass : W,
) -> @JavaUtil.Set[@AndroidUtil.Size]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__get_output_sizes.invoke_obj_obj(
    self.0,
    klass.as_class().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn RecommendedStreamConfigurationMap::get_output_sizes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__get_output_sizes_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getOutputSizes",
  b"(I)Ljava/util/Set;", false,
)

///|
/// signature: (I)Ljava/util/Set<Landroid/util/Size;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getOutputSizes(int)>
pub fn RecommendedStreamConfigurationMap::get_output_sizes_int(
  self : RecommendedStreamConfigurationMap,
  format : Int32,
) -> @JavaUtil.Set[@AndroidUtil.Size]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__get_output_sizes_int.invoke_obj_i32(
    self.0,
    format,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn RecommendedStreamConfigurationMap::get_output_sizes_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__get_output_stall_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getOutputStallDuration",
  b"(Ljava/lang/Class;Landroid/util/Size;)J", false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;Landroid/util/Size;)J
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getOutputStallDuration(java.lang.Class,%20android.util.Size)>
pub fn[T0 : @JavaLang.IsClass, T1 : @AndroidUtil.IsSize] RecommendedStreamConfigurationMap::get_output_stall_duration(
  self : RecommendedStreamConfigurationMap,
  klass : T0,
  size : T1,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recommended_stream_configuration_map__get_output_stall_duration.borrow_args(
    2,
  )
  let held0 = klass.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let value = m_recommended_stream_configuration_map__get_output_stall_duration.invoke_i64(
    self.0,
    args,
  )
  m_recommended_stream_configuration_map__get_output_stall_duration.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn RecommendedStreamConfigurationMap::get_output_stall_duration_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__get_output_stall_duration_int_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getOutputStallDuration",
  b"(ILandroid/util/Size;)J", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getOutputStallDuration(int,%20android.util.Size)>
pub fn[T : @AndroidUtil.IsSize] RecommendedStreamConfigurationMap::get_output_stall_duration_int_size(
  self : RecommendedStreamConfigurationMap,
  format : Int32,
  size : T,
) -> Int64 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let args = m_recommended_stream_configuration_map__get_output_stall_duration_int_size.borrow_args(
    2,
  )
  args.set_i32(0, format)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let value = m_recommended_stream_configuration_map__get_output_stall_duration_int_size.invoke_i64(
    self.0,
    args,
  )
  m_recommended_stream_configuration_map__get_output_stall_duration_int_size.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
pub fn RecommendedStreamConfigurationMap::get_output_stall_duration_int_size_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__get_valid_output_formats_for_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getValidOutputFormatsForInput",
  b"(I)Ljava/util/Set;", false,
)

///|
/// signature: (I)Ljava/util/Set<Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getValidOutputFormatsForInput(int)>
pub fn RecommendedStreamConfigurationMap::get_valid_output_formats_for_input(
  self : RecommendedStreamConfigurationMap,
  input_format : Int32,
) -> @JavaUtil.Set[@JavaLang.Integer]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__get_valid_output_formats_for_input.invoke_obj_i32(
    self.0,
    input_format,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn RecommendedStreamConfigurationMap::get_valid_output_formats_for_input_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__high_speed_video_fps_ranges : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getHighSpeedVideoFpsRanges",
  b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Landroid/util/Range<Ljava/lang/Integer;>;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getHighSpeedVideoFpsRanges()>
pub fn RecommendedStreamConfigurationMap::high_speed_video_fps_ranges(
  self : RecommendedStreamConfigurationMap,
) -> @JavaUtil.Set[@AndroidUtil.Range[@JavaLang.Integer]]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__high_speed_video_fps_ranges.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn RecommendedStreamConfigurationMap::high_speed_video_fps_ranges_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__high_speed_video_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getHighSpeedVideoSizes",
  b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Landroid/util/Size;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getHighSpeedVideoSizes()>
pub fn RecommendedStreamConfigurationMap::high_speed_video_sizes(
  self : RecommendedStreamConfigurationMap,
) -> @JavaUtil.Set[@AndroidUtil.Size]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__high_speed_video_sizes.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn RecommendedStreamConfigurationMap::high_speed_video_sizes_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__input_formats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getInputFormats",
  b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getInputFormats()>
pub fn RecommendedStreamConfigurationMap::input_formats(
  self : RecommendedStreamConfigurationMap,
) -> @JavaUtil.Set[@JavaLang.Integer]? raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__input_formats.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JavaUtil.Set::from_jobject(obj))
  }
}

///|
pub fn RecommendedStreamConfigurationMap::input_formats_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__is_output_supported_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"isOutputSupportedFor",
  b"(Landroid/view/Surface;)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#isOutputSupportedFor(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] RecommendedStreamConfigurationMap::is_output_supported_for(
  self : RecommendedStreamConfigurationMap,
  surface : T,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__is_output_supported_for.invoke_bool_obj(
    self.0,
    surface.as_surface().as_jobject(),
  )
  value
}

///|
pub fn RecommendedStreamConfigurationMap::is_output_supported_for_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__is_output_supported_for_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"isOutputSupportedFor",
  b"(I)Z", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#isOutputSupportedFor(int)>
pub fn RecommendedStreamConfigurationMap::is_output_supported_for_int(
  self : RecommendedStreamConfigurationMap,
  format : Int32,
) -> Bool raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__is_output_supported_for_int.invoke_bool_i32(
    self.0,
    format,
  )
  value
}

///|
pub fn RecommendedStreamConfigurationMap::is_output_supported_for_int_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__output_formats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getOutputFormats",
  b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/lang/Integer;>;
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getOutputFormats()>
pub fn RecommendedStreamConfigurationMap::output_formats(
  self : RecommendedStreamConfigurationMap,
) -> @JavaUtil.Set[@JavaLang.Integer] raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__output_formats.invoke_obj_0(
    self.0,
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
pub fn RecommendedStreamConfigurationMap::output_formats_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
let m_recommended_stream_configuration_map__recommended_use_case : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/RecommendedStreamConfigurationMap", b"getRecommendedUseCase",
  b"()I", false,
)

///|
/// Since: Android 29 (API 29) (floor API 26); older devices raise JniError (is_unavailable()).
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/RecommendedStreamConfigurationMap#getRecommendedUseCase()>
pub fn RecommendedStreamConfigurationMap::recommended_use_case(
  self : RecommendedStreamConfigurationMap,
) -> Int32 raise @JniRuntime.JniError {
  @JniRuntime.require_api(29)
  let value = m_recommended_stream_configuration_map__recommended_use_case.invoke_i32_0(
    self.0,
  )
  value
}

///|
pub fn RecommendedStreamConfigurationMap::recommended_use_case_available() -> Bool {
  @JniRuntime.api_available(29)
}

///|
pub fn[T : @JniRuntime.JavaObject] RecommendedStreamConfigurationMap::cast(
  obj : T,
) -> RecommendedStreamConfigurationMap? {
  @JniRuntime.cast(obj.as_jobject())
}
