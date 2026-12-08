///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap>
/// java: android.hardware.camera2.params.StreamConfigurationMap
pub struct StreamConfigurationMap(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for StreamConfigurationMap with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for StreamConfigurationMap with fn from_jobject(
  obj,
) {
  StreamConfigurationMap(obj)
}

///|
pub impl @JniRuntime.JavaObject for StreamConfigurationMap with fn static_class_name() {
  Some(b"android/hardware/camera2/params/StreamConfigurationMap")
}

///|
pub impl Eq for StreamConfigurationMap with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for StreamConfigurationMap with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for StreamConfigurationMap with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend StreamConfigurationMap with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend StreamConfigurationMap with Eq::{equal, not_equal}

///|
pub extend StreamConfigurationMap with Hash::{hash_combine, hash}

///|
pub extend StreamConfigurationMap with Show::{output, to_string}

///|
pub impl @debug.Debug for StreamConfigurationMap with fn to_repr(self) {
  @debug.Repr::opaque_(
    "StreamConfigurationMap",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend StreamConfigurationMap with @debug.Debug::{to_repr}

///|
pub(open) trait IsStreamConfigurationMap {
  fn as_stream_configuration_map(Self) -> StreamConfigurationMap
}

///|
pub impl IsStreamConfigurationMap for StreamConfigurationMap with fn as_stream_configuration_map(
  self,
) {
  self
}

///|
pub extend StreamConfigurationMap with IsStreamConfigurationMap::{
  as_stream_configuration_map,
}

///|
pub impl @JavaLang.IsObject for StreamConfigurationMap with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend StreamConfigurationMap with @JavaLang.IsObject::{as_object}

///|
let m_stream_configuration_map__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] StreamConfigurationMap::equals(
  self : StreamConfigurationMap,
  obj : T,
) -> Bool {
  let value = m_stream_configuration_map__equals.invoke_bool_obj(
    self.0,
    obj.as_object().as_jobject(),
  )
  value
}

///|
let m_stream_configuration_map__get_high_resolution_output_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getHighResolutionOutputSizes",
  b"(I)[Landroid/util/Size;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getHighResolutionOutputSizes(int)>
pub fn StreamConfigurationMap::get_high_resolution_output_sizes(
  self : StreamConfigurationMap,
  format : Int32,
) -> @JniRuntime.JObjectArray[@AndroidUtil.Size]? {
  let value = m_stream_configuration_map__get_high_resolution_output_sizes.invoke_obj_i32(
    self.0,
    format,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__get_high_speed_video_fps_ranges_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getHighSpeedVideoFpsRangesFor",
  b"(Landroid/util/Size;)[Landroid/util/Range;", false,
)

///|
/// signature: (Landroid/util/Size;)[Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getHighSpeedVideoFpsRangesFor(android.util.Size)>
pub fn[T : @AndroidUtil.IsSize] StreamConfigurationMap::get_high_speed_video_fps_ranges_for(
  self : StreamConfigurationMap,
  size : T,
) -> @JniRuntime.JObjectArray[@AndroidUtil.Range[@JavaLang.Integer]]? {
  let value = m_stream_configuration_map__get_high_speed_video_fps_ranges_for.invoke_obj_obj(
    self.0,
    size.as_size().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__get_high_speed_video_sizes_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getHighSpeedVideoSizesFor",
  b"(Landroid/util/Range;)[Landroid/util/Size;", false,
)

///|
/// signature: (Landroid/util/Range<Ljava/lang/Integer;>;)[Landroid/util/Size;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getHighSpeedVideoSizesFor(android.util.Range)>
pub fn[T : @AndroidUtil.IsRange] StreamConfigurationMap::get_high_speed_video_sizes_for(
  self : StreamConfigurationMap,
  fps_range : T,
) -> @JniRuntime.JObjectArray[@AndroidUtil.Size]? {
  let value = m_stream_configuration_map__get_high_speed_video_sizes_for.invoke_obj_obj(
    self.0,
    fps_range.as_range().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__get_input_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getInputSizes", b"(I)[Landroid/util/Size;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getInputSizes(int)>
pub fn StreamConfigurationMap::get_input_sizes(
  self : StreamConfigurationMap,
  format : Int32,
) -> @JniRuntime.JObjectArray[@AndroidUtil.Size]? {
  let value = m_stream_configuration_map__get_input_sizes.invoke_obj_i32(
    self.0,
    format,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__get_output_min_frame_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getOutputMinFrameDuration",
  b"(Ljava/lang/Class;Landroid/util/Size;)J", false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;Landroid/util/Size;)J
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getOutputMinFrameDuration(java.lang.Class,%20android.util.Size)>
pub fn[T0 : @JavaLang.IsClass, T1 : @AndroidUtil.IsSize] StreamConfigurationMap::get_output_min_frame_duration(
  self : StreamConfigurationMap,
  klass : T0,
  size : T1,
) -> Int64 {
  let args = m_stream_configuration_map__get_output_min_frame_duration.borrow_args(
    2,
  )
  let held0 = klass.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let value = m_stream_configuration_map__get_output_min_frame_duration.invoke_i64(
    self.0,
    args,
  )
  m_stream_configuration_map__get_output_min_frame_duration.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_stream_configuration_map__get_output_min_frame_duration_int_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getOutputMinFrameDuration",
  b"(ILandroid/util/Size;)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getOutputMinFrameDuration(int,%20android.util.Size)>
pub fn[T : @AndroidUtil.IsSize] StreamConfigurationMap::get_output_min_frame_duration_int_size(
  self : StreamConfigurationMap,
  format : Int32,
  size : T,
) -> Int64 {
  let args = m_stream_configuration_map__get_output_min_frame_duration_int_size.borrow_args(
    2,
  )
  args.set_i32(0, format)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let value = m_stream_configuration_map__get_output_min_frame_duration_int_size.invoke_i64(
    self.0,
    args,
  )
  m_stream_configuration_map__get_output_min_frame_duration_int_size.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_stream_configuration_map__get_output_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getOutputSizes", b"(Ljava/lang/Class;)[Landroid/util/Size;",
  false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)[Landroid/util/Size;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getOutputSizes(java.lang.Class)>
pub fn[W : @JavaLang.IsClass] StreamConfigurationMap::get_output_sizes(
  self : StreamConfigurationMap,
  klass : W,
) -> @JniRuntime.JObjectArray[@AndroidUtil.Size]? {
  let value = m_stream_configuration_map__get_output_sizes.invoke_obj_obj(
    self.0,
    klass.as_class().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__get_output_sizes_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getOutputSizes", b"(I)[Landroid/util/Size;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getOutputSizes(int)>
pub fn StreamConfigurationMap::get_output_sizes_int(
  self : StreamConfigurationMap,
  format : Int32,
) -> @JniRuntime.JObjectArray[@AndroidUtil.Size]? {
  let value = m_stream_configuration_map__get_output_sizes_int.invoke_obj_i32(
    self.0,
    format,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__get_output_stall_duration : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getOutputStallDuration",
  b"(Ljava/lang/Class;Landroid/util/Size;)J", false,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;Landroid/util/Size;)J
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getOutputStallDuration(java.lang.Class,%20android.util.Size)>
pub fn[T0 : @JavaLang.IsClass, T1 : @AndroidUtil.IsSize] StreamConfigurationMap::get_output_stall_duration(
  self : StreamConfigurationMap,
  klass : T0,
  size : T1,
) -> Int64 {
  let args = m_stream_configuration_map__get_output_stall_duration.borrow_args(
    2,
  )
  let held0 = klass.as_class().as_jobject()
  args.set_obj(0, held0)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let value = m_stream_configuration_map__get_output_stall_duration.invoke_i64(
    self.0,
    args,
  )
  m_stream_configuration_map__get_output_stall_duration.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_stream_configuration_map__get_output_stall_duration_int_size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getOutputStallDuration",
  b"(ILandroid/util/Size;)J", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getOutputStallDuration(int,%20android.util.Size)>
pub fn[T : @AndroidUtil.IsSize] StreamConfigurationMap::get_output_stall_duration_int_size(
  self : StreamConfigurationMap,
  format : Int32,
  size : T,
) -> Int64 {
  let args = m_stream_configuration_map__get_output_stall_duration_int_size.borrow_args(
    2,
  )
  args.set_i32(0, format)
  let held1 = size.as_size().as_jobject()
  args.set_obj(1, held1)
  let value = m_stream_configuration_map__get_output_stall_duration_int_size.invoke_i64(
    self.0,
    args,
  )
  m_stream_configuration_map__get_output_stall_duration_int_size.release_args()
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_stream_configuration_map__get_valid_output_formats_for_input : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getValidOutputFormatsForInput",
  b"(I)[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getValidOutputFormatsForInput(int)>
pub fn StreamConfigurationMap::get_valid_output_formats_for_input(
  self : StreamConfigurationMap,
  input_format : Int32,
) -> @JniRuntime.JIntArray? {
  let value = m_stream_configuration_map__get_valid_output_formats_for_input.invoke_obj_i32(
    self.0,
    input_format,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"hashCode", b"()I",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#hashCode()>
pub fn StreamConfigurationMap::hash_code(
  self : StreamConfigurationMap,
) -> Int32 {
  let value = m_stream_configuration_map__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_stream_configuration_map__high_speed_video_fps_ranges : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getHighSpeedVideoFpsRanges",
  b"()[Landroid/util/Range;", false,
)

///|
/// signature: ()[Landroid/util/Range<Ljava/lang/Integer;>;
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getHighSpeedVideoFpsRanges()>
pub fn StreamConfigurationMap::high_speed_video_fps_ranges(
  self : StreamConfigurationMap,
) -> @JniRuntime.JObjectArray[@AndroidUtil.Range[@JavaLang.Integer]]? {
  let value = m_stream_configuration_map__high_speed_video_fps_ranges.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__high_speed_video_sizes : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getHighSpeedVideoSizes",
  b"()[Landroid/util/Size;", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getHighSpeedVideoSizes()>
pub fn StreamConfigurationMap::high_speed_video_sizes(
  self : StreamConfigurationMap,
) -> @JniRuntime.JObjectArray[@AndroidUtil.Size]? {
  let value = m_stream_configuration_map__high_speed_video_sizes.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JObjectArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__input_formats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getInputFormats",
  b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getInputFormats()>
pub fn StreamConfigurationMap::input_formats(
  self : StreamConfigurationMap,
) -> @JniRuntime.JIntArray? {
  let value = m_stream_configuration_map__input_formats.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__is_output_supported_for : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"isOutputSupportedFor",
  b"(Landroid/view/Surface;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#isOutputSupportedFor(android.view.Surface)>
pub fn[T : @AndroidView.IsSurface] StreamConfigurationMap::is_output_supported_for(
  self : StreamConfigurationMap,
  surface : T,
) -> Bool {
  let value = m_stream_configuration_map__is_output_supported_for.invoke_bool_obj(
    self.0,
    surface.as_surface().as_jobject(),
  )
  value
}

///|
let m_stream_configuration_map__is_output_supported_for_class : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"isOutputSupportedFor",
  b"(Ljava/lang/Class;)Z", true,
)

///|
/// signature: <T:Ljava/lang/Object;>(Ljava/lang/Class<TT;>;)Z
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#isOutputSupportedFor(java.lang.Class)>
pub fn[W : @JavaLang.IsClass] StreamConfigurationMap::is_output_supported_for_class(
  klass : W,
) -> Bool {
  let value = m_stream_configuration_map__is_output_supported_for_class.invoke_static_bool_obj(
    klass.as_class().as_jobject(),
  )
  value
}

///|
let m_stream_configuration_map__is_output_supported_for_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"isOutputSupportedFor",
  b"(I)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#isOutputSupportedFor(int)>
pub fn StreamConfigurationMap::is_output_supported_for_int(
  self : StreamConfigurationMap,
  format : Int32,
) -> Bool {
  let value = m_stream_configuration_map__is_output_supported_for_int.invoke_bool_i32(
    self.0,
    format,
  )
  value
}

///|
let m_stream_configuration_map__output_formats : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"getOutputFormats",
  b"()[I", false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#getOutputFormats()>
pub fn StreamConfigurationMap::output_formats(
  self : StreamConfigurationMap,
) -> @JniRuntime.JIntArray? {
  let value = m_stream_configuration_map__output_formats.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(@JniRuntime.JIntArray::from_jobject(obj))
  }
}

///|
let m_stream_configuration_map__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"android/hardware/camera2/params/StreamConfigurationMap", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/android/hardware/camera2/params/StreamConfigurationMap#toString()>
pub fn StreamConfigurationMap::to_string_(
  self : StreamConfigurationMap,
) -> String? {
  let value = m_stream_configuration_map__to_string_.invoke_string_0(self.0)
  value
}

///|
pub fn[T : @JniRuntime.JavaObject] StreamConfigurationMap::cast(
  obj : T,
) -> StreamConfigurationMap? {
  @JniRuntime.cast(obj.as_jobject())
}
